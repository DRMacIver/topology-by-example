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
private theorem fact0 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.CantorCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic2 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) (Countable TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic11 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : RegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic12 (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact12 fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic11 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : T2Space TopologyByExample.CantorCubeTwoToC.Space)) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact16 fact17 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic149 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact16 fact17 fact15 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic149 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact16 fact17 fact15 fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space))) fact3 fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic37 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (Finite TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space)) fact14 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact17 fact7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic108 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact16 fact17 fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space))) fact11 fact17 fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h54 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h53 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) h54 fact7
  exact h53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) fact15 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic46 (PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) (IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space)) fact10 fact33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic143 (Finite TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic108 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (Countable TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) fact37 fact38 fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact37 fact38 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h73 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h72 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h73 fact45
    exact h72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact38 fact46 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h76 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h75 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic36 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h76 fact45 fact43
  exact h75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic70 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact38 fact42 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h82 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h81 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic36 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h82 fact45 fact43
  exact h81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h86 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h83 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic39 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) h86 fact45 fact52
    exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h89 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h88 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h89 fact45
    exact h88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space))) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact52 fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h94 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h93 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic102 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h94 fact37 fact45 fact43
  exact h93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic55 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space)) fact38 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space)) fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact62 fact38 fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact42 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (SecondCountableTopology TopologyByExample.FranklinRajagopalan)))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(SecondCountableTopology (sp2)) :=
  have _h117 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan)))) fact70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(Finite (sp2)) :=
  propLogic0 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)) : T2Space TopologyByExample.BucketHandle.Space)) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h125 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h124 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) h125 fact76 fact77
  exact h124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic108 (CompactSpace TopologyByExample.BucketHandle.Space) (Countable TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.BucketHandle.Space)) : ∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) fact73 fact75 fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(Countable (sp2)) :=
  have _h127 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h128 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (Countable (sp2)) ↔ (Countable TopologyByExample.BucketHandle.Space) ∧ (Countable TopologyByExample.CompactFranklinRajagopalan))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogic17 (FirstCountableTopology TopologyByExample.BucketHandle.Space) (SecondCountableTopology TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)) : FirstCountableTopology TopologyByExample.BucketHandle.Space)) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogic27 (Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BucketHandle.Space) (FirstCountableTopology TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BucketHandle.Space)) : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum)) fact73 fact75 fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum))) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic15 (Cardinal.mk (sp2) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2) : Cardinal.mk (sp2) ≤ Cardinal.continuum)) fact83 fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.BucketHandle.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space)) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan)))) fact88 fact89 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp2)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.WeightAtMostContinuum (sp2))) fact87 fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : ((PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) → (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h149 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h150 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologicalSpace.MetrizableSpace (sp2)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.BucketHandle.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space)) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic15 (TopologicalSpace.SeparableSpace (sp2)) (TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : TopologicalSpace.SeparableSpace (sp2))) fact97 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp2)) : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic17 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic17 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic34 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact104 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic35 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) fact102 fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(FirstCountableTopology (sp2)) :=
  have _h169 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan)))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  have _h173 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h174 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic0 (FrechetUrysohnSpace (sp2)) (TopologyByExample.RadialSpace (sp2)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)) : TopologyByExample.RadialSpace (sp2))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(SequentialSpace (sp2)) :=
  have _h180 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h181 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((SequentialSpace (sp2)) → (SequentialSpace TopologyByExample.BucketHandle.Space)) ∧ ((SequentialSpace (sp2)) → (SequentialSpace TopologyByExample.CompactFranklinRajagopalan)))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  have _h184 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h185 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.BucketHandle.Space) (FrechetUrysohnSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)) : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space)) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.BucketHandle.Space) (SequentialSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)) : SequentialSpace TopologyByExample.BucketHandle.Space)) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (CompactSpace TopologyByExample.BucketHandle.Space) (CountablyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)) : CountablyCompactSpace TopologyByExample.BucketHandle.Space)) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.BucketHandle.Space) (SequentialSpace TopologyByExample.BucketHandle.Space) (SeqCompactSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) : SeqCompactSpace TopologyByExample.BucketHandle.Space)) fact117 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic17 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : SeqCompactSpace (sp2) :=
  propLogic15 (SeqCompactSpace (sp2)) (SeqCompactSpace TopologyByExample.BucketHandle.Space) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : SeqCompactSpace (sp2))) fact119 fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic17 (T1Space TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)) : T1Space TopologyByExample.BucketHandle.Space)) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogic0 (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic62 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) (T1Space TopologyByExample.BucketHandle.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space)) fact122 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h206 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h207 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic41 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.HasNontrivialConvergentSequence (sp2))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp2)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan)))) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)) : ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan)))) fact89 fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : T2Space (sp2) :=
  propLogic15 (T2Space (sp2)) (T2Space TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : T2Space (sp2))) fact75 fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp2)) (SeqCompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp2)) : ¬(SeqCompactSpace (sp2)))) fact128 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(PerfectlyNormalSpace (sp2)) :=
  have _h216 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((PerfectlyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic34 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (ParacompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact104 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) → (ParacompactSpace TopologyByExample.FranklinRajagopalan)))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  have _h223 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h224 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp2)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan)))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.BucketHandle.Space) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic43 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((T1Space TopologyByExample.CompactFranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.BucketHandle.Space) ∨ (DiscreteTopology TopologyByExample.CompactFranklinRajagopalan)) ∧ ((T1Space TopologyByExample.BucketHandle.Space) → (FirstCountableTopology TopologyByExample.BucketHandle.Space) → (CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) ∨ (DiscreteTopology TopologyByExample.BucketHandle.Space)))) fact94 fact122 fact82 fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  have _h233 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h234 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic23 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp2)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan)))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic0 (TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic75 (TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) (T1Space TopologyByExample.BucketHandle.Space) (TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)) : TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space)) fact122 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h241 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h242 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan))) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BucketHandle.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space)) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (IndiscreteTopology TopologyByExample.BucketHandle.Space) (ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)) : IndiscreteTopology TopologyByExample.BucketHandle.Space)) fact76 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h249 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h250 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (ZeroDimensionalSpace (sp2)) ↔ (ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) ∧ (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(PreirreducibleSpace TopologyByExample.BucketHandle.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.BucketHandle.Space) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.BucketHandle.Space)) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.BucketHandle.Space) (ExtremallyDisconnected TopologyByExample.BucketHandle.Space) (PreirreducibleSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BucketHandle.Space)) : PreirreducibleSpace TopologyByExample.BucketHandle.Space)) fact76 fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(ExtremallyDisconnected (sp2)) :=
  have _h257 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((ExtremallyDisconnected (sp2)) → (ExtremallyDisconnected TopologyByExample.BucketHandle.Space)))) fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : RegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space) (RegularSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BucketHandle.Space)) : RegularSpace TopologyByExample.BucketHandle.Space)) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic11 (CompactSpace TopologyByExample.BucketHandle.Space) (WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BucketHandle.Space)) : WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space)) fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : CompletelyRegularSpace TopologyByExample.BucketHandle.Space :=
  propLogic15 (CompletelyRegularSpace TopologyByExample.BucketHandle.Space) (RegularSpace TopologyByExample.BucketHandle.Space) (WeaklyLocallyCompactSpace TopologyByExample.BucketHandle.Space) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.BucketHandle.Space)) : CompletelyRegularSpace TopologyByExample.BucketHandle.Space)) fact148 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space) (T2Space TopologyByExample.BucketHandle.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BucketHandle.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space))) fact150 fact75 fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h268 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h269 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.BucketHandle.Space)) ∧ ((TopologyByExample.FSpace (sp2)) → (TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan)))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  have _h272 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h273 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : ((CompactSpace TopologyByExample.BucketHandle.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder)))) fact73 fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (Countable TopologyByExample.CompactFranklinRajagopalan) ↔ (Countable TopologyByExample.FranklinRajagopalan))) fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic21 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : Countable TopologyByExample.CompactFranklinRajagopalan)) fact155 fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  have _h284 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h285 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.DyadicSpace (sp2)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan)) fact161 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  have _h294 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h295 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) : FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan)) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  have _h302 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h303 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BucketHandle.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)) : (T1Space TopologyByExample.CompactFranklinRajagopalan) ↔ (T1Space TopologyByExample.FranklinRajagopalan))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (T1Space TopologyByExample.CompactFranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan)) fact155 fact167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic141 _ _ ((«conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.FranklinRajagopalan)) : ((DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) → (CompactSpace TopologyByExample.FranklinRajagopalan)))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic46 (PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan) (DiscreteTopology TopologyByExample.CompactFranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactFranklinRajagopalan)) : DiscreteTopology TopologyByExample.CompactFranklinRajagopalan)) fact168 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(PreconnectedSpace (sp2)) :=
  have _h314 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  have _h315 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : (PreconnectedSpace (sp2)) ↔ (PreconnectedSpace TopologyByExample.BucketHandle.Space) ∧ (PreconnectedSpace TopologyByExample.CompactFranklinRajagopalan))) fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : CompactSpace (sp2) :=
  propLogic15 (CompactSpace (sp2)) (CompactSpace TopologyByExample.BucketHandle.Space) (CompactSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) : CompactSpace (sp2))) fact73 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(SecondCountableTopology (sp9)) :=
  have _h325 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SecondCountableTopology (sp9)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(Finite (sp9)) :=
  propLogic0 (Finite (sp9)) (SecondCountableTopology (sp9)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp9)) : SecondCountableTopology (sp9))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(Countable (sp9)) :=
  have _h329 : Nonempty (ℕ → Bool) := inferInstance
  have _h330 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic79 _ _ _ ((«conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Countable (sp9)) ↔ (Countable (ℕ → Bool)) ∧ (Countable TopologyByExample.FortTwoToC.Space))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact182 fact183 fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(Cardinal.mk (sp9) ≤ Cardinal.continuum) :=
  have _h341 : Nonempty (ℕ → Bool) := inferInstance
  have _h342 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp9) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(TopologyByExample.WeightAtMostContinuum (sp9)) :=
  have _h345 : Nonempty (ℕ → Bool) := inferInstance
  have _h346 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp9)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact182 fact183 fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  have _h353 : Nonempty (ℕ → Bool) := inferInstance
  have _h354 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.MetrizableSpace (sp9)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact183 fact191 fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  have _h363 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologicalSpace.SeparableSpace (sp9)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic56 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact182 fact183 fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic93 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact182 fact183 fact195 fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h370 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(FirstCountableTopology (sp9)) :=
  have _h373 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((FirstCountableTopology (sp9)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : Finite Bool :=
  have h382 : Finite Bool := inferInstance
  let : Finite Bool := h382
  (by
    let X := Bool
    let h_finite := h382
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace Bool)) fact200 fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace Bool)) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-corson-compact» (X := (Bool)) : TopologyByExample.CorsonCompactSpace (ℕ → Bool))) fact204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic80 (TopologyByExample.CorsonCompactSpace (sp9)) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace (sp9))) fact205 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : FrechetUrysohnSpace (sp9) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp9)) (FrechetUrysohnSpace (sp9)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp9)) : FrechetUrysohnSpace (sp9))) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : CompactSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : T2Space (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : FirstCountableTopology (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : SequentialSpace (sp9) :=
  propLogic145 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((SequentialSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) → (SequentialSpace (sp9))) ∧ ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (SequentialSpace TopologyByExample.FortTwoToC.Space) → (SequentialSpace (sp9))))) fact208 fact210 fact213 fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : SecondCountableTopology (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic146 _ _ _ _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace (ℕ → Bool)) → (T2Space (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp9))) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (ℕ → Bool)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp9))))) fact208 fact210 fact218 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.RadialSpace (sp9) :=
  propLogic11 (FrechetUrysohnSpace (sp9)) (TopologyByExample.RadialSpace (sp9)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp9)) : TopologyByExample.RadialSpace (sp9))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : SeqCompactSpace Bool :=
  propLogic50 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact200 fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : SeqCompactSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : SeqCompactSpace (sp9) :=
  propLogic80 (SeqCompactSpace (sp9)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace (sp9))) fact224 fact195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact224 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  have _h433 : Nonempty (ℕ → Bool) := inferInstance
  have _h434 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic85 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp9))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp9)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : T2Space (sp9) :=
  propLogic80 (T2Space (sp9)) (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : T2Space (sp9))) fact210 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp9)) (SeqCompactSpace (sp9)) (T2Space (sp9)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp9)) : ¬(SeqCompactSpace (sp9)))) fact229 fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact231 fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(PerfectlyNormalSpace (sp9)) :=
  have _h445 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((PerfectlyNormalSpace (sp9)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (Bool)) : T1Space Bool)) fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : T1Space (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-t1» (X := (Bool)) : (T1Space (ℕ → Bool)) ↔ (T1Space Bool))) fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(Subsingleton Bool) :=
  have h455 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h455
  (by
    let X := Bool
    let h_nontrivial := h455
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-discrete» (X := (Bool)) : ((DiscreteTopology (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (DiscreteTopology (ℕ → Bool))))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(CompletelyNormalSpace (sp9)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((T1Space TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp9)) → (PerfectlyNormalSpace (ℕ → Bool)) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space (ℕ → Bool)) → (FirstCountableTopology (ℕ → Bool)) → (CompletelyNormalSpace (sp9)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology (ℕ → Bool))))) fact232 fact235 fact213 fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic21 (CompletelyNormalSpace (sp9)) (TopologyByExample.HereditarilyParacompactSpace (sp9)) (T2Space (sp9)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp9)) : CompletelyNormalSpace (sp9))) fact229 fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  have _h462 : Nonempty (ℕ → Bool) := inferInstance
  have _h463 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic84 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp9)) → (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp9)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic86 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  have _h468 : Nonempty (ℕ → Bool) := inferInstance
  have _h469 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic79 _ _ _ ((«conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ScatteredSpace (sp9)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space))) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-zero-dimensional» (X := (Bool)) : (ZeroDimensionalSpace (ℕ → Bool)) ↔ (ZeroDimensionalSpace Bool))) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic99 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact247 fact183 fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ZeroDimensionalSpace (sp9) :=
  propLogic80 (ZeroDimensionalSpace (sp9)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace (sp9))) fact245 fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic34 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact224 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic46 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact210 fact250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(ExtremallyDisconnected (sp9)) :=
  have _h486 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((ExtremallyDisconnected (sp9)) → (ExtremallyDisconnected (ℕ → Bool))))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic82 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic47 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact254 fact210 fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(TopologyByExample.FSpace (sp9)) :=
  have _h495 : Nonempty (ℕ → Bool) := inferInstance
  have _h496 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.FSpace (sp9)) → (TopologyByExample.FSpace (ℕ → Bool))) ∧ ((TopologyByExample.FSpace (sp9)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h500 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h499 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic64 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h500 fact219 fact187
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  have _h501 : Nonempty (ℕ → Bool) := inferInstance
  have _h502 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic150 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace (ℕ → Bool)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)))) fact182 fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  have _h507 : Nonempty (ℕ → Bool) := inferInstance
  have _h508 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic81 _ _ _ ((«conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.DyadicSpace (sp9)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-eberlein-compact» (X := (Bool)) : TopologyByExample.EberleinCompactSpace (ℕ → Bool))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic80 (TopologyByExample.EberleinCompactSpace (sp9)) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.EberleinCompactSpace (sp9))) fact261 fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(PreconnectedSpace Bool) :=
  propLogic90 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ («conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)) : Subsingleton Bool)) fact201 fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic91 _ _ ((«conditional_rule.countable-power-connected» (X := (Bool)) : (PreconnectedSpace (ℕ → Bool)) ↔ (PreconnectedSpace Bool))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(PreconnectedSpace (sp9)) :=
  have _h519 : Nonempty (ℕ → Bool) := inferInstance
  have _h520 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic79 _ _ _ ((«conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : (PreconnectedSpace (sp9)) ↔ (PreconnectedSpace (ℕ → Bool)) ∧ (PreconnectedSpace TopologyByExample.FortTwoToC.Space))) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : CompactSpace (sp9) :=
  propLogic80 (CompactSpace (sp9)) (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (sp9))) fact208 fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic6 (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) (CompactSpace TopologyByExample.ContinuumCube) (FirstCountableTopology TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)) : Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) fact267 fact268 fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic2 (FirstCountableTopology TopologyByExample.ContinuumCube) (SecondCountableTopology TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)) : FirstCountableTopology TopologyByExample.ContinuumCube)) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(SecondCountableTopology (sp6)) :=
  have _h532 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((SecondCountableTopology (sp6)) → (SecondCountableTopology TopologyByExample.ContinuumCube)))) fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(Finite (sp6)) :=
  propLogic0 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp6)) : SecondCountableTopology (sp6))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic74 (CompactSpace TopologyByExample.ContinuumCube) (Countable TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact267 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(Countable (sp6)) :=
  have _h538 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h539 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (Countable (sp6)) ↔ (Countable TopologyByExample.ContinuumCube) ∧ (Countable TopologyByExample.Helly.Space))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  have _h542 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h543 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (Cardinal.mk (sp6) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum))) fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic11 (CompactSpace TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube)) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic15 (RegularSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)) : RegularSpace TopologyByExample.ContinuumCube)) fact268 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic39 (RegularSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube)) fact279 fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1) : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum)) fact285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic31 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space)) fact283 fact284 fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic15 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : TopologyByExample.WeightAtMostContinuum (sp6))) fact282 fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)) : CompletelyNormalSpace TopologyByExample.ContinuumCube)) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) : PerfectlyNormalSpace TopologyByExample.ContinuumCube)) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h562 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h563 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space))) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic15 (TopologicalSpace.SeparableSpace (sp6)) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : TopologicalSpace.SeparableSpace (sp6))) fact279 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (sp6)) : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(FirstCountableTopology (sp6)) :=
  have _h570 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((FirstCountableTopology (sp6)) → (FirstCountableTopology TopologyByExample.ContinuumCube)))) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic9 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact267 fact268 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h576 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h577 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.RadialSpace (sp6)) → (TopologyByExample.RadialSpace TopologyByExample.Helly.Space)))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic0 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)) : TopologyByExample.RadialSpace (sp6))) fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic11 (CompactSpace TopologyByExample.ContinuumCube) (CountablyCompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)) : CountablyCompactSpace TopologyByExample.ContinuumCube)) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.ContinuumCube) (SequentialSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact300 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(SequentialSpace (sp6)) :=
  have _h585 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h586 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((SequentialSpace (sp6)) → (SequentialSpace TopologyByExample.ContinuumCube)) ∧ ((SequentialSpace (sp6)) → (SequentialSpace TopologyByExample.Helly.Space)))) fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h591 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h592 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.CountablyTightSpace (sp6)) → (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space)))) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : TopologyByExample.ContainsBetaNat (sp6) :=
  have _h596 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h597 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic14 _ _ _ ((«conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) → (TopologyByExample.ContainsBetaNat (sp6))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) → (TopologyByExample.ContainsBetaNat (sp6))))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : T2Space (sp6) :=
  propLogic15 (T2Space (sp6)) (T2Space TopologyByExample.ContinuumCube) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : T2Space (sp6))) fact268 fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(SeqCompactSpace (sp6)) :=
  propLogic8 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)) : ¬(SeqCompactSpace (sp6)))) fact305 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic2 (Countable TopologyByExample.ContinuumCube) (Finite TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)) : Countable TopologyByExample.ContinuumCube)) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic37 (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) (Finite TopologyByExample.ContinuumCube) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube)) fact308 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h607 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h608 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic41 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space)))) fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h611 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((PerfectlyNormalSpace (sp6)) → (PerfectlyNormalSpace TopologyByExample.ContinuumCube)))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)) : CompletelyNormalSpace TopologyByExample.ContinuumCube)) fact268 fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h616 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h617 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp6)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space)))) fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(CompletelyNormalSpace (sp6)) :=
  have _h620 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((CompletelyNormalSpace (sp6)) → (CompletelyNormalSpace TopologyByExample.ContinuumCube)))) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h625 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h626 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp6)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space)))) fact316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic108 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact267 fact268 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h631 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h632 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space))) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) : LocallyPathConnectedSpace TopologyByExample.ContinuumCube)) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.ContinuumCube) (LocallyPathConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)) : LocallyConnectedSpace TopologyByExample.ContinuumCube)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.ContinuumCube) (PerfectlyNormalSpace TopologyByExample.ContinuumCube) (ZeroDimensionalSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) : PerfectlyNormalSpace TopologyByExample.ContinuumCube)) fact322 fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h641 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h642 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (ZeroDimensionalSpace (sp6)) ↔ (ZeroDimensionalSpace TopologyByExample.ContinuumCube) ∧ (ZeroDimensionalSpace TopologyByExample.Helly.Space))) fact323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic17 (PreconnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)) : PreconnectedSpace TopologyByExample.ContinuumCube)) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic16 (CompactSpace TopologyByExample.ContinuumCube) (NormalSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)) : NormalSpace TopologyByExample.ContinuumCube)) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 (CompactSpace TopologyByExample.ContinuumCube) (SeqCompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) : SeqCompactSpace TopologyByExample.ContinuumCube)) fact267 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic74 (NormalSpace TopologyByExample.ContinuumCube) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) (TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube)) fact328 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.ContinuumCube) (TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube)) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic12 (PreconnectedSpace TopologyByExample.ContinuumCube) (ExtremallyDisconnected TopologyByExample.ContinuumCube) (PreirreducibleSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)) : PreirreducibleSpace TopologyByExample.ContinuumCube)) fact327 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h659 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((ExtremallyDisconnected (sp6)) → (ExtremallyDisconnected TopologyByExample.ContinuumCube)))) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic16 (CompactSpace TopologyByExample.ContinuumCube) (TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)) : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube)) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.ContinuumCube) (TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)) : CompletelyRegularSpace TopologyByExample.ContinuumCube)) fact334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.ContinuumCube) (TopologyByExample.FSpace TopologyByExample.ContinuumCube) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) (T2Space TopologyByExample.ContinuumCube) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube))) fact335 fact268 fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h668 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h669 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic10 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ ((TopologyByExample.FSpace (sp6)) → (TopologyByExample.FSpace TopologyByExample.Helly.Space)))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h673 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h672 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) h673 fact289
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h674 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h675 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic24 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : ((CompactSpace TopologyByExample.ContinuumCube) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.Helly.Space) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder)))) fact267 fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)) : CompletelyNormalSpace TopologyByExample.Helly.Space)) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)) : PerfectlyNormalSpace TopologyByExample.Helly.Space)) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic75 (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space)) fact340 fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h684 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h685 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic32 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.DyadicSpace TopologyByExample.Helly.Space))) fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) fact346 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h692 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h693 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space))) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) (TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) : TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) fact279 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h698 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h699 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic3 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space))) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space)) fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)) : PreconnectedSpace TopologyByExample.Helly.Space)) fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : PreconnectedSpace (sp6) :=
  propLogic15 (PreconnectedSpace (sp6)) (PreconnectedSpace TopologyByExample.ContinuumCube) (PreconnectedSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : PreconnectedSpace (sp6))) fact327 fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : CompactSpace (sp6) :=
  propLogic15 (CompactSpace (sp6)) (CompactSpace TopologyByExample.ContinuumCube) (CompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)) : CompactSpace (sp6))) fact267 fact283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(SecondCountableTopology (sp4)) :=
  have _h711 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SecondCountableTopology (sp4)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(Finite (sp4)) :=
  propLogic0 (Finite (sp4)) (SecondCountableTopology (sp4)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp4)) : SecondCountableTopology (sp4))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Countable TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(Countable (sp4)) :=
  have _h717 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h718 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Countable (sp4)) ↔ (Countable TopologyByExample.FortTwoToC.Space) ∧ (Countable (OnePoint TopologyByExample.OmegaOne)))) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h721 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h722 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h725 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h726 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h729 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h730 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h733 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologicalSpace.SeparableSpace (sp4)) → (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h736 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(FirstCountableTopology (sp4)) :=
  have _h739 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((FirstCountableTopology (sp4)) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic17 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)) : T1Space TopologyByExample.FortTwoToC.Space)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h749 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h748 : T2Space TopologyByExample.OmegaOne := propLogic11 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h749 fact368
    exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : T1Space TopologyByExample.OmegaOne :=
  propLogic17 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)) : T1Space TopologyByExample.OmegaOne)) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ («conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1) : CountablyCompactSpace TopologyByExample.OmegaOne)) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic34 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact372 fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic35 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)) : ((T1Space TopologyByExample.OmegaOne) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) → (LindelofSpace TopologyByExample.OmegaOne)))) fact370 fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h756 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h745 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic36 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h756 fact367 fact375
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact195 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic83 _ _ _ _ _ _ _ ((«conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.RadialSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.RadialSpace (sp4)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact366 fact376 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic0 (FrechetUrysohnSpace (sp4)) (TopologyByExample.RadialSpace (sp4)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)) : TopologyByExample.RadialSpace (sp4))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(SequentialSpace (sp4)) :=
  have _h764 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h765 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic84 _ _ _ ((«conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((SequentialSpace (sp4)) → (SequentialSpace TopologyByExample.FortTwoToC.Space)) ∧ ((SequentialSpace (sp4)) → (SequentialSpace (OnePoint TopologyByExample.OmegaOne))))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h768 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h769 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic84 _ _ _ ((«conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.CountablyTightSpace (sp4)) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))))) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)) : ((FirstCountableTopology TopologyByExample.OmegaOne) → (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : SeqCompactSpace (sp4) :=
  propLogic80 (SeqCompactSpace (sp4)) (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : SeqCompactSpace (sp4))) fact195 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h776 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h777 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic85 _ _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne))))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)) : ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (T2Space TopologyByExample.OmegaOne)) ∧ ((T2Space (OnePoint TopologyByExample.OmegaOne)) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne)) ∧ ((T2Space TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (T2Space (OnePoint TopologyByExample.OmegaOne))))) fact369 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : T2Space (sp4) :=
  propLogic80 (T2Space (sp4)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : T2Space (sp4))) fact183 fact389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp4)) (SeqCompactSpace (sp4)) (T2Space (sp4)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)) : ¬(SeqCompactSpace (sp4)))) fact390 fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h786 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic34 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)) : CompactSpace TopologyByExample.OmegaOne)) fact372 fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) → (ParacompactSpace TopologyByExample.OmegaOne)))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h793 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h794 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic84 _ _ _ ((«conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilyParacompactSpace (sp4)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (sp4)) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)) : ((PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) → (PerfectlyNormalSpace TopologyByExample.OmegaOne)))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic12 (CompactSpace TopologyByExample.FortTwoToC.Space) (DiscreteTopology TopologyByExample.FortTwoToC.Space) (Finite TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact182 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic87 _ _ _ _ _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((T1Space (OnePoint TopologyByExample.OmegaOne)) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∨ (DiscreteTopology (OnePoint TopologyByExample.OmegaOne))) ∧ ((T1Space TopologyByExample.FortTwoToC.Space) → (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) → (CompletelyNormalSpace (sp4)) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∨ (DiscreteTopology TopologyByExample.FortTwoToC.Space)))) fact397 fact366 fact190 fact398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h803 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h804 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp4)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic80 (TopologyByExample.ScatteredSpace (sp4)) (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.ScatteredSpace (sp4))) fact194 fact402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic50 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)) : TotallyDisconnectedSpace TopologyByExample.OmegaOne)) fact401 fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic51 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)) : ZeroDimensionalSpace TopologyByExample.OmegaOne)) fact369 fact404 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic88 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)) : ((ZeroDimensionalSpace TopologyByExample.OmegaOne) → (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) → (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne))))) fact405 fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ZeroDimensionalSpace (sp4) :=
  propLogic80 (ZeroDimensionalSpace (sp4)) (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ZeroDimensionalSpace (sp4))) fact248 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact195 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic46 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact183 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h823 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((ExtremallyDisconnected (sp4)) → (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space)))) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic47 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact411 fact183 fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h830 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h831 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic89 _ _ _ ((«conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space)) ∧ ((TopologyByExample.FSpace (sp4)) → (TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h834 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h835 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic126 _ _ _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace (OnePoint TopologyByExample.OmegaOne)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder)))) fact182 fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h838 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h839 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) : SequentialSpace (OnePoint TopologyByExample.OmegaOne))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h848 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h849 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h852 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h853 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic81 _ _ _ ((«conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic46 (PreconnectedSpace TopologyByExample.FortTwoToC.Space) (IndiscreteTopology TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)) : IndiscreteTopology TopologyByExample.FortTwoToC.Space)) fact248 fact421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(PreconnectedSpace (sp4)) :=
  have _h860 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h861 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic79 _ _ _ ((«conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : (PreconnectedSpace (sp4)) ↔ (PreconnectedSpace TopologyByExample.FortTwoToC.Space) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OmegaOne)))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)) : ((CompactSpace (OnePoint TopologyByExample.OmegaOne)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : CompactSpace (sp4) :=
  propLogic80 (CompactSpace (sp4)) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (CompactSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)) : CompactSpace (sp4))) fact182 fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h871 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h871
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h871
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(SecondCountableTopology (sp5)) :=
  have _h873 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-second-countable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((SecondCountableTopology (sp5)) → (SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(Finite (sp5)) :=
  propLogic0 (Finite (sp5)) (SecondCountableTopology (sp5)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp5)) : SecondCountableTopology (sp5))) fact428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic13 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum))) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) (Countable (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum)) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(Countable (sp5)) :=
  have _h881 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h882 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ ((«conditional_rule.product-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (Countable (sp5)) ↔ (Countable (OnePoint (WithDiscreteTopology ℝ))) ∧ (Countable (OnePoint (WithDiscreteTopology ℝ))))) fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum)) fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic94 (Cardinal.mk (sp5) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (fun h1 h2 ↦ («conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2) : Cardinal.mk (sp5) ≤ Cardinal.continuum)) fact434 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic31 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)))) fact436 fact437 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic94 (TopologyByExample.WeightAtMostContinuum (sp5)) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.WeightAtMostContinuum (sp5))) fact438 fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h897 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h898 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ ((«conditional_rule.product-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))))) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact443 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h905 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-separable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologicalSpace.SeparableSpace (sp5)) → (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic90 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact442 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h910 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-countable-chain-condition-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(FirstCountableTopology (sp5)) :=
  have _h913 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-first-countable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((FirstCountableTopology (sp5)) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic94 (TopologyByExample.CorsonCompactSpace (sp5)) (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CorsonCompactSpace (sp5))) fact443 fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : FrechetUrysohnSpace (sp5) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace (sp5)) (FrechetUrysohnSpace (sp5)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)) : FrechetUrysohnSpace (sp5))) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : SequentialSpace (sp5) :=
  propLogic11 (FrechetUrysohnSpace (sp5)) (SequentialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp5)) : SequentialSpace (sp5))) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic122 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)))) fact436 fact437 fact452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)))) fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic95 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (sp5))) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (T2Space (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.CountablyTightSpace (sp5))))) fact436 fact437 fact455 fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : TopologyByExample.RadialSpace (sp5) :=
  propLogic11 (FrechetUrysohnSpace (sp5)) (TopologyByExample.RadialSpace (sp5)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)) : TopologyByExample.RadialSpace (sp5))) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : SeqCompactSpace (sp5) :=
  propLogic94 (SeqCompactSpace (sp5)) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : SeqCompactSpace (sp5))) fact458 fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h937 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h937
  have h938 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h937
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h938
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h937
    let h_infinite := h938
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic25 (Finite (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))) fact458 fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h940 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h941 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic96 _ _ ((«conditional_rule.product-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)))))) fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : T2Space (sp5) :=
  propLogic94 (T2Space (sp5)) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : T2Space (sp5))) fact437 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (sp5)) (SeqCompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)) : ¬(SeqCompactSpace (sp5)))) fact463 fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)))) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))) fact465 fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h952 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((PerfectlyNormalSpace (sp5)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (T1Space (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))) : T1Space (OnePoint (WithDiscreteTopology ℝ)))) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h960 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h960
  have h961 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h960
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h961
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h960
    let h_infinite := h961
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic13 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic97 _ _ _ _ _ ((«conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((T1Space (OnePoint (WithDiscreteTopology ℝ))) → (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompletelyNormalSpace (sp5)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∨ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((T1Space (OnePoint (WithDiscreteTopology ℝ))) → (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) → (CompletelyNormalSpace (sp5)) → (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) ∨ (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))))) fact466 fact468 fact453 fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic21 (CompletelyNormalSpace (sp5)) (TopologyByExample.HereditarilyParacompactSpace (sp5)) (T2Space (sp5)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)) : CompletelyNormalSpace (sp5))) fact463 fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h968 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h969 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic98 _ _ ((«conditional_rule.product-hereditarily-separable-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((TopologyByExample.HereditarilySeparableSpace (sp5)) → (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic94 (TopologyByExample.ScatteredSpace (sp5)) (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.ScatteredSpace (sp5))) fact475 fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ZeroDimensionalSpace (sp5) :=
  propLogic94 (ZeroDimensionalSpace (sp5)) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ZeroDimensionalSpace (sp5))) fact477 fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic34 (Finite (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) : Finite (OnePoint (WithDiscreteTopology ℝ)))) fact458 fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)))) fact437 fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h983 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic1 _ _ ((«conditional_rule.product-extremally-disconnected-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((ExtremallyDisconnected (sp5)) → (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ)))))) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)))) fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic47 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) : ¬(TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))))) fact482 fact437 fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h990 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h991 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic98 _ _ ((«conditional_rule.product-f-space-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))) ∧ ((TopologyByExample.FSpace (sp5)) → (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ)))))) fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h995 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h994 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic123 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h995 fact436 fact452 fact426
  exact h994
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h996 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h997 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic100 _ _ _ ((«conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)) ∧ ((CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder)))) fact436 fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ («conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) : TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ)))) fact487 fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h1004 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1005 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ ((«conditional_rule.product-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))))) fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic94 (TopologyByExample.EberleinCompactSpace (sp5)) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : TopologyByExample.EberleinCompactSpace (sp5))) fact442 fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic50 (TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ))) (T1Space (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)))) fact475 fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic46 (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) (TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) : DiscreteTopology (OnePoint (WithDiscreteTopology ℝ)))) fact491 fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(PreconnectedSpace (sp5)) :=
  have _h1014 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1015 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ ((«conditional_rule.product-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : (PreconnectedSpace (sp5)) ↔ (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))))) fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : CompactSpace (sp5) :=
  propLogic94 (CompactSpace (sp5)) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) : CompactSpace (sp5))) fact436 fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (Finite TopologyByExample.StoneCechUncountable.Space) (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : SecondCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : ¬(Countable TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (Countable TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) fact501 fact502 fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) fact501 fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space)) : Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) fact501 fact502 fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic16 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact507 fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : DiscreteTopology TopologyByExample.StoneCechUncountable.Space)) fact508 fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic151 (Finite TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) fact497 fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (SequentialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact511 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space)) fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic7 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (Finite TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)) fact515 fact501 fact502 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic9 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact501 fact502 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) : FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) fact511 fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) : CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) fact502 fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic108 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact501 fact502 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic50 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space)) : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space)) fact507 fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space) (TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space)) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic51 (T2Space TopologyByExample.StoneCechUncountable.Space) (TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space) (WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space) (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space)) fact502 fact525 fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h1076 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h1075 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) h1076 fact511 fact513
  exact h1075
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) : FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) fact529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : ¬(PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) : ∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : ¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic90 (PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) : PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space)) fact507 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic17 (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.finite-t1-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact534 fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(Finite (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (Finite (sp7)) ↔ (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (Finite Bool))) fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologicalSpace.SeparableSpace (sp7)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologicalSpace.SeparableSpace Bool))) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(Countable (sp7)) :=
  propLogic0 (Countable (sp7)) (TopologicalSpace.SeparableSpace (sp7)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp7)) : TopologicalSpace.SeparableSpace (sp7))) fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk Bool ≤ Cardinal.continuum))) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.WeightAtMostContinuum (sp7)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.WeightAtMostContinuum Bool))) fact545 fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact548 fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologicalSpace.MetrizableSpace (sp7)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologicalSpace.MetrizableSpace Bool))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Bool), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) fact548 fact533 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : ¬(FirstCountableTopology (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (FirstCountableTopology (sp7)) ↔ (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (FirstCountableTopology Bool))) fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact542 fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact548 fact533 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (FrechetUrysohnSpace (sp7)) ↔ (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (FrechetUrysohnSpace Bool))) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact559 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : ¬(SequentialSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (SequentialSpace (sp7)) ↔ (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (SequentialSpace Bool))) fact560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.CountablyTightSpace (sp7)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.CountablyTightSpace Bool))) fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.RadialSpace (sp7)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.RadialSpace Bool))) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(SeqCompactSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (SeqCompactSpace (sp7)) ↔ (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (SeqCompactSpace Bool))) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic13 (Finite Bool) (TopologyByExample.HasNontrivialConvergentSequence Bool) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp7)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Bool) → (TopologyByExample.HasNontrivialConvergentSequence (sp7))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp7)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence Bool)))) fact566 fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat Bool) → (TopologyByExample.ContainsBetaNat (sp7))) ∧ ((TopologyByExample.ContainsBetaNat (sp7)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∨ (TopologyByExample.ContainsBetaNat Bool)))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (PerfectlyNormalSpace (sp7)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (PerfectlyNormalSpace Bool))) fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact533 fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.HereditarilyParacompactSpace (sp7)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace Bool))) fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (CompletelyNormalSpace (sp7)) ↔ (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (CompletelyNormalSpace Bool))) fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.HereditarilySeparableSpace (sp7)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.HereditarilySeparableSpace Bool))) fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic108 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact548 fact533 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.ScatteredSpace Bool))) fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact580 fact581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (ZeroDimensionalSpace (sp7)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (ZeroDimensionalSpace Bool))) fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (ExtremallyDisconnected (sp7)) ↔ (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (ExtremallyDisconnected Bool))) fact584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.FSpace (sp7)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.FSpace Bool))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h1179 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h1178 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) h1179 fact570
  exact h1178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic132 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace Bool) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace Bool) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) → (CompactSpace Bool) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)))) fact548 fact200 fact587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.DyadicSpace (sp7)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.DyadicSpace Bool))) fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) fact545 fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) fact590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.EberleinCompactSpace (sp7)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.EberleinCompactSpace Bool))) fact591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (TopologyByExample.CorsonCompactSpace (sp7)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (TopologyByExample.CorsonCompactSpace Bool))) fact590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(PreconnectedSpace (sp7)) :=
  have _h1192 : Nonempty TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.nonempty
  have h1194 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1194
  have _h1193 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1194
    exact (inferInstance))
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : ((PreconnectedSpace (sp7)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : CompactSpace (sp7) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (CompactSpace (sp7)) ↔ (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (CompactSpace Bool))) fact548 fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : T2Space (sp7) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)) (Y := (Bool)) : (T2Space (sp7)) ↔ (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (T2Space Bool))) fact533 fact209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(Finite (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Finite (sp3)) ↔ (Finite TopologyByExample.FortTwoToC.Space) ∧ (Finite (OnePoint TopologyByExample.OpenLongRay)))) fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologicalSpace.MetrizableSpace (sp3)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : ¬(FirstCountableTopology (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) : SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (FrechetUrysohnSpace (sp3)) ↔ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : ¬(SequentialSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CountablyTightSpace (sp3)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)))) fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : TopologyByExample.RadialSpace (sp3) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.RadialSpace (sp3)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)))) fact191 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic40 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : SeqCompactSpace (sp3) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact195 fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HasNontrivialConvergentSequence (sp3))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp3)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay))))) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact246 fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1240 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1239 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic17 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h1240 fact619
    exact h1239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1242 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1241 : T2Space TopologyByExample.OpenLongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h1242 fact619
    exact h1241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic105 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact620 fact621 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic55 (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (sp3))) ∧ ((TopologyByExample.ContainsBetaNat (sp3)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact618 fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilyParacompactSpace (sp3)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : CompletelyNormalSpace (sp3) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompletelyNormalSpace (sp3)) ↔ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact617 fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)))) fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic44 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact632 fact634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic33 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (sp3)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)))) fact636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic17 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic5 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact639 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ZeroDimensionalSpace (sp3)) ↔ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)))) fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (ExtremallyDisconnected (sp3)) ↔ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay)))) fact409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.FSpace (sp3)) ↔ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay)))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (OnePoint TopologyByExample.OpenLongRay)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic132 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)))) fact182 fact647 fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.DyadicSpace (sp3)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay)))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(PreconnectedSpace (sp3)) :=
  have _h1293 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h1294 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic65 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((PreconnectedSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : CompactSpace (sp3) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (CompactSpace (sp3)) ↔ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)))) fact182 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (OnePoint TopologyByExample.OpenLongRay)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact621 fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : T2Space (sp3) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : (T2Space (sp3)) ↔ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)))) fact183 fact656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(Finite (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Finite (sp1)) ↔ (Finite TopologyByExample.LexicographicCubeKappa.Space) ∧ (Finite (OnePoint TopologyByExample.RationalSequence)))) fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp1)) : TopologicalSpace.SeparableSpace (sp1))) fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum))) fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic15 (RegularSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)) : RegularSpace TopologyByExample.RationalSequence)) fact663 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic39 (RegularSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)) fact664 fact665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)) : ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence))) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space TopologyByExample.RationalSequence) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence)))) fact662 fact663 fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)))) fact42 fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(FirstCountableTopology (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) ∧ (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)))) fact43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)))) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(SequentialSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)))) fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence))) fact675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : TopologyByExample.RadialSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)))) fact46 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : SeqCompactSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact53 fact678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence))))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic30 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)) : ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (T2Space TopologyByExample.RationalSequence)) ∧ ((T2Space (OnePoint TopologyByExample.RationalSequence)) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence)) ∧ ((T2Space TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (T2Space (OnePoint TopologyByExample.RationalSequence))))) fact663 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) (T2Space (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)) : ¬(SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact681 fact678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic104 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))))) fact55 fact682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic148 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ («conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2) : ¬(NormalSpace TopologyByExample.RationalSequence))) fact664 fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ ((«conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)) : ((CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) → (NormalSpace TopologyByExample.RationalSequence)))) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic81 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)))) fact688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace TopologyByExample.RationalSequence)) fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic51 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)) : ZeroDimensionalSpace TopologyByExample.RationalSequence)) fact663 fact693 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic88 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)) : ((ZeroDimensionalSpace TopologyByExample.RationalSequence) → (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) → (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence))))) fact694 fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : ZeroDimensionalSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)))) fact59 fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) ∧ (ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence)))) fact61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence)))) fact63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)) : ((CompactSpace (OnePoint TopologyByExample.RationalSequence)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h1374 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h1373 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) h1374 fact688
  exact h1373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic107 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (CompactSpace (OnePoint TopologyByExample.RationalSequence)) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)))) fact37 fact699 fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : T1Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic17 (T1Space TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : T1Space TopologyByExample.LexicographicCubeKappa.Space)) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : T0Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic17 (T0Space TopologyByExample.LexicographicCubeKappa.Space) (T1Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : T0Space TopologyByExample.LexicographicCubeKappa.Space)) fact705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic59 (T0Space TopologyByExample.LexicographicCubeKappa.Space) (TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space)) fact59 fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) (TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) fact707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)) : (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence))) fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : T1Space TopologyByExample.RationalSequence :=
  propLogic17 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)) : T1Space TopologyByExample.RationalSequence)) fact663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)) : (T1Space (OnePoint TopologyByExample.RationalSequence)) ↔ (T1Space TopologyByExample.RationalSequence))) fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic50 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (T1Space (OnePoint TopologyByExample.RationalSequence)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ («conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)) : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence))) fact710 fact712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : TotallyDisconnectedSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)))) fact708 fact713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : ¬(DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : ¬(DiscreteTopology (sp1)) :=
  propLogic79 _ _ _ ((«conditional_rule.sum-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) ∧ (DiscreteTopology (OnePoint TopologyByExample.RationalSequence)))) fact715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : ¬(PreconnectedSpace (sp1)) :=
  propLogic46 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TotallyDisconnectedSpace (sp1)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)) : DiscreteTopology (sp1))) fact714 fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : CompactSpace (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (CompactSpace (OnePoint TopologyByExample.RationalSequence)))) fact37 fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : T2Space (sp1) :=
  propLogic103 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.LexicographicCubeKappa.Space) ∧ (T2Space (OnePoint TopologyByExample.RationalSequence)))) fact38 fact681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : ¬(SecondCountableTopology (sp8)) :=
  propLogic141 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)) : ((SecondCountableTopology (sp8)) → (SecondCountableTopology TopologyByExample.DoubleArrow)))) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : ¬(Finite (sp8)) :=
  propLogic0 (Finite (sp8)) (SecondCountableTopology (sp8)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : FirstCountableTopology (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)) : (FirstCountableTopology (sp8)) ↔ (FirstCountableTopology TopologyByExample.DoubleArrow))) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : ¬(Countable (sp8)) :=
  propLogic75 (Countable (sp8)) (FirstCountableTopology (sp8)) (SecondCountableTopology (sp8)) (fun _ _ ↦ («conditional_rule.countable-first-countable-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact724 fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1425 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1424 : CompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h1425 fact729
    exact h1424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : T2Space TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic31 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact730 fact732 fact727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.WeightAtMostContinuum (sp8)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow))) fact733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic46 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact735 fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic141 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)) : ((TopologicalSpace.MetrizableSpace (sp8)) → (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)))) fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow))) fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : FrechetUrysohnSpace (sp8) :=
  propLogic11 (FirstCountableTopology (sp8)) (FrechetUrysohnSpace (sp8)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp8)) : FrechetUrysohnSpace (sp8))) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : SequentialSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.DoubleArrow)) : (SequentialSpace (sp8)) ↔ (SequentialSpace TopologyByExample.DoubleArrow))) fact743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1452 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h1451 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1452 fact729
    exact h1451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1453 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h1450 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic15 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h1453 fact745 fact735
    exact h1450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic153 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : ((CompactSpace TopologyByExample.DoubleArrow) → (T2Space TopologyByExample.DoubleArrow) → (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) → (TopologyByExample.CountablyTightSpace (sp8))) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (T2Space TopologyByExample.DoubleArrow) → (TopologyByExample.CountablyTightSpace (sp8)) → (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)))) fact730 fact732 fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : TopologyByExample.RadialSpace (sp8) :=
  propLogic11 (FrechetUrysohnSpace (sp8)) (TopologyByExample.RadialSpace (sp8)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)) : TopologyByExample.RadialSpace (sp8))) fact741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1462 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1459 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic39 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h1462 fact745 fact750
    exact h1459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : SeqCompactSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) : (SeqCompactSpace (sp8)) ↔ (SeqCompactSpace TopologyByExample.DoubleArrow))) fact751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic25 (Finite (sp8)) (TopologyByExample.HasNontrivialConvergentSequence (sp8)) (SeqCompactSpace (sp8)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp8)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (sp8))) fact752 fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic55 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic91 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.ContainsBetaNat (sp8)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow))) fact754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1473 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1472 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic56 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h1473 fact730 fact745 fact723
    exact h1472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic16 (CompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)) : NormalSpace TopologyByExample.DoubleArrow)) fact730 fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : T1Space TopologyByExample.DoubleArrow :=
  propLogic17 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic137 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (PerfectlyNormalSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 _ _ ↦ («conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : PerfectlyNormalSpace TopologyByExample.DoubleArrow)) fact756 fact739 fact757 fact758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : PerfectlyNormalSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) : (PerfectlyNormalSpace (sp8)) ↔ (PerfectlyNormalSpace TopologyByExample.DoubleArrow))) fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic11 (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (LindelofSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)) : LindelofSpace TopologyByExample.DoubleArrow)) fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : LindelofSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)) : (LindelofSpace (sp8)) ↔ (LindelofSpace TopologyByExample.DoubleArrow))) fact762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : HereditarilyLindelofSpace (sp8) :=
  propLogic15 (HereditarilyLindelofSpace (sp8)) (LindelofSpace (sp8)) (PerfectlyNormalSpace (sp8)) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp8)) : HereditarilyLindelofSpace (sp8))) fact763 fact760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic15 (RegularSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)) : RegularSpace TopologyByExample.DoubleArrow)) fact732 fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : RegularSpace (sp8) :=
  propLogic11 (RegularSpace TopologyByExample.DoubleArrow) (RegularSpace (sp8)) (fun _ ↦ («conditional_rule.uniform-cone-regular» (X := (TopologyByExample.DoubleArrow)) : RegularSpace (sp8))) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic16 (HereditarilyLindelofSpace (sp8)) (TopologyByExample.HereditarilyParacompactSpace (sp8)) (RegularSpace (sp8)) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp8)) : TopologyByExample.HereditarilyParacompactSpace (sp8))) fact764 fact767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : CompletelyNormalSpace (sp8) :=
  propLogic17 (CompletelyNormalSpace (sp8)) (PerfectlyNormalSpace (sp8)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp8)) : CompletelyNormalSpace (sp8))) fact760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow))) fact746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : CountablyCompactSpace (sp8) :=
  propLogic82 _ _ ((«conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)) : (CountablyCompactSpace (sp8)) ↔ (CountablyCompactSpace TopologyByExample.DoubleArrow))) fact750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : CompactSpace (sp8) :=
  propLogic80 (CompactSpace (sp8)) (CountablyCompactSpace (sp8)) (LindelofSpace (sp8)) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (sp8)) : CompactSpace (sp8))) fact763 fact771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : T2Space (sp8) :=
  propLogic11 (T2Space TopologyByExample.DoubleArrow) (T2Space (sp8)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space (sp8))) fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic57 (CompactSpace (sp8)) (Countable (sp8)) (FirstCountableTopology (sp8)) (TopologyByExample.ScatteredSpace (sp8)) (T2Space (sp8)) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp8)) : Countable (sp8))) fact772 fact773 fact724 fact725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic29 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.PathPreconnectedSpace (sp8)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : PreconnectedSpace (sp8) :=
  propLogic17 (PreconnectedSpace (sp8)) (TopologyByExample.PathPreconnectedSpace (sp8)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp8)) : PreconnectedSpace (sp8))) fact775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : ¬(IndiscreteTopology (sp8)) :=
  propLogic0 (IndiscreteTopology (sp8)) (SecondCountableTopology (sp8)) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic5 (PreconnectedSpace (sp8)) (IndiscreteTopology (sp8)) (ZeroDimensionalSpace (sp8)) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)) : IndiscreteTopology (sp8))) fact776 fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (DiscreteTopology TopologyByExample.DoubleArrow) (LocallyConnectedSpace TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact779 fact780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : ¬(LocallyConnectedSpace (sp8)) :=
  propLogic141 _ _ ((«conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)) : ((LocallyConnectedSpace (sp8)) → (LocallyConnectedSpace TopologyByExample.DoubleArrow)))) fact781
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : ¬(PreirreducibleSpace (sp8)) :=
  propLogic0 (PreirreducibleSpace (sp8)) (LocallyConnectedSpace (sp8)) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (sp8)) : LocallyConnectedSpace (sp8))) fact782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic12 (PreconnectedSpace (sp8)) (ExtremallyDisconnected (sp8)) (PreirreducibleSpace (sp8)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (sp8)) : PreirreducibleSpace (sp8))) fact776 fact783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic63 (CompactSpace (sp8)) (TopologyByExample.ContainsBetaNat (sp8)) (TopologyByExample.FSpace (sp8)) (Finite (sp8)) (T2Space (sp8)) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp8)) (h4 := h4) : TopologyByExample.ContainsBetaNat (sp8))) fact772 fact773 fact722 fact755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic141 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) : ((∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (Finite TopologyByExample.DoubleArrow)))) fact786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic75 (TopologyByExample.DyadicSpace (sp8)) (FirstCountableTopology (sp8)) (TopologicalSpace.MetrizableSpace (sp8)) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (sp8)) : TopologicalSpace.MetrizableSpace (sp8))) fact724 fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact739 fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic91 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.EberleinCompactSpace (sp8)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow))) fact789
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic46 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact735 fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic91 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)) : (TopologyByExample.CorsonCompactSpace (sp8)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow))) fact791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : TopologyByExample.HasClosedPoint (sp8) :=
  propLogic29 _ ((«conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)) : ((TopologyByExample.HasClosedPoint (sp8)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic29 _ ((«conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : ¬(SecondCountableTopology (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-second-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp8)) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SecondCountableTopology (sp0)) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp0)) : SecondCountableTopology (sp0))) fact795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T2Space TopologyByExample.CompactSupercontinuumStar.Space)) fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : T1Space TopologyByExample.CompactSupercontinuumStar.Space)) fact799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h1560 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space)) fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : T1Space TopologyByExample.OpenLongRay :=
  propLogic17 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact803 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)) : (T1Space (OnePoint TopologyByExample.OpenLongRay)) ↔ (T1Space TopologyByExample.OpenLongRay))) fact802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact804 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h1567 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) (T1Space (OnePoint TopologyByExample.OpenLongRay)) (fun _ ↦ («conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay))) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact805 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact806 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact807 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact808 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact809 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) fact807 fact799 fact808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact810 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic60 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact799 fact806 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact811 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact812 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-separable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp8)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.SeparableSpace (sp0)) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact813 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact814 : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) → (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum)))) fact801 fact804 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact815 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-cardinality-at-most-c» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (Cardinal.mk (sp8) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) → (Cardinal.mk (sp0) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (sp8) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (Cardinal.mk (sp0) ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)))) fact793 fact794 fact814
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact816 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact817 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-weight-at-most-c» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp8)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.WeightAtMostContinuum (sp0)) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact816
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact818 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-metrizable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp8)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact819 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact807 fact799 fact805 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact820 : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact801 fact804 fact819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact821 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-countable-chain-condition» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)))) fact793 fact794 fact820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact822 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) fact807 fact799 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact823 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact824 : ¬(FirstCountableTopology (sp0)) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-first-countable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp8)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FirstCountableTopology (sp0)) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact825 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact826 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-frechet-urysohn» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp8)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (FrechetUrysohnSpace (sp0)) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact827 : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact828 : ¬(SequentialSpace (sp0)) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-sequential» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp8)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp0)) → (SequentialSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SequentialSpace (sp0)) → (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact829 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact830 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic69 _ _ _ _ _ ((«conditional_rule.wedge-countable-tightness» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp8)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CountablyTightSpace (sp0)) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact829
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact831 : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact806 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact832 : TopologyByExample.RadialSpace (sp0) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-radial» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp8)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.RadialSpace (sp0)) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact749 fact831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact833 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact834 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact835 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic39 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact833 fact834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact836 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact835 fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact837 : SeqCompactSpace (sp0) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-sequentially-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp8)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (SeqCompactSpace (sp0)) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact752 fact836
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact838 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic171 _ _ _ _ _ ((«conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (sp8)) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence (sp8)) ∨ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact839 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact840 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact839 fact799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact841 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic55 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space))) fact840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact842 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) ∨ (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact841 fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact843 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic73 _ _ _ _ _ ((«conditional_rule.wedge-contains-beta-nat» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (sp8)) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat (sp8)) ∨ (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact755 fact842
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact844 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) fact834 fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact845 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact846 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-perfectly-normal» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp8)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PerfectlyNormalSpace (sp0)) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact847 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact848 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-paracompact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp8)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilyParacompactSpace (sp0)) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact849 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact840 fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact850 : CompletelyNormalSpace (sp0) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-completely-normal» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp8)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompletelyNormalSpace (sp0)) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact769 fact849
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact851 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact852 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact853 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic66 _ _ _ _ _ ((«conditional_rule.wedge-hereditarily-separable» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp8)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.HereditarilySeparableSpace (sp0)) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact852
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact854 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-scattered» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp8)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.ScatteredSpace (sp0)) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact855 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp8)) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (ZeroDimensionalSpace (sp0)) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact856 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space) → (T2Space (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact799 fact656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact857 : T2Space (sp0) :=
  propLogic68 _ _ _ _ _ ((«conditional_rule.wedge-t2» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp8)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp0)) → (T2Space (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (T2Space (sp0)) → (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact773 fact856
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact858 : ¬(DiscreteTopology (sp8)) :=
  propLogic0 (DiscreteTopology (sp8)) (TopologicalSpace.MetrizableSpace (sp8)) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (sp8)) : TopologicalSpace.MetrizableSpace (sp8))) fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact859 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic5 (PreconnectedSpace (sp8)) (DiscreteTopology (sp8)) (TotallyDisconnectedSpace (sp8)) (fun _ _ ↦ («conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp8)) : DiscreteTopology (sp8))) fact776 fact858
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact860 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic2 (TotallyDisconnectedSpace (sp8)) (TotallySeparatedSpace (sp8)) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (sp8)) : TotallyDisconnectedSpace (sp8))) fact859
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact861 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-totally-separated» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp8)) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TotallySeparatedSpace (sp0)) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact862 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic75 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)) : TotallySeparatedSpace (sp0))) fact857 fact861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact863 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic172 _ _ _ _ _ ((«conditional_rule.wedge-f-space-reflection» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.FSpace (sp0)) → (TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact785
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact864 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact865 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact866 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact865
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact867 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact866 fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact868 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact864 fact867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact869 : PreconnectedSpace (sp0) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-connected» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp8)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (PreconnectedSpace (sp0)) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact776 fact868
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact870 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic71 _ _ _ _ _ ((«conditional_rule.wedge-locally-connected» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp8)) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp0)) → (LocallyConnectedSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (LocallyConnectedSpace (sp0)) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact871 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h1691 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h1680 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic12 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) h1691 fact869 fact870
  exact h1680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact872 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic2 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp0)) : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact873 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-eberlein-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp8)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.EberleinCompactSpace (sp0)) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact790
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact874 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic67 _ _ _ _ _ ((«conditional_rule.wedge-corson-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp8)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (TopologyByExample.CorsonCompactSpace (sp0)) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact875 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (OnePoint TopologyByExample.OpenLongRay)) : ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ ((TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) → (TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (OnePoint TopologyByExample.OpenLongRay))))) fact801 fact804 fact807 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact876 : CompactSpace (sp0) :=
  propLogic77 _ _ _ _ _ ((«conditional_rule.wedge-compact» (X := (sp8)) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) : ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp8)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp0))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp0)) → (CompactSpace (sp8))) ∧ ((TopologyByExample.HasClosedPoint (sp8)) → (TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) → (CompactSpace (sp0)) → (CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))))) fact793 fact794 fact772 fact875
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨fact2, fact6, fact4, fact0, fact9, fact13, fact15, fact18, fact19, fact21, fact20, fact22, fact23, fact24, fact3, fact8, fact25, fact7, fact26, fact27, fact10, fact29, fact28, fact30, fact14, fact31, fact32, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false fact2) (dec_false fact6) (dec_false fact4) (dec_false fact0) (dec_false fact9) (dec_false fact13) (dec_true fact15) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact20) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_true fact3) (dec_false fact8) (dec_false fact25) (dec_false fact7) (dec_false fact26) (dec_false fact27) (dec_true fact10) (dec_false fact29) (dec_false fact28) (dec_false fact30) (dec_true fact14) (dec_false fact31) (dec_false fact32) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact16, fact17⟩, realises7⟩
-- 0001000000011100010010010000: lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(Finite TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space)) := ⟨fact36, fact40, fact41, fact42, fact44, fact47, fact48, fact43, fact50, fact49, fact51, fact46, fact53, fact35, fact55, fact56, fact57, fact54, fact58, fact39, fact59, fact61, fact63, fact45, fact64, fact66, fact65, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (TopologyByExample.LexicographicCubeKappa.Space) = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  Core.mk_realises 9582600 (dec_false fact36) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact44) (dec_false fact47) (dec_false fact48) (dec_false fact43) (dec_false fact50) (dec_false fact49) (dec_false fact51) (dec_true fact46) (dec_true fact53) (dec_true fact35) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact54) (dec_false fact58) (dec_false fact39) (dec_true fact59) (dec_false fact61) (dec_false fact63) (dec_true fact45) (dec_false fact64) (dec_false fact66) (dec_false fact65) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicCubeKappa.Space), inferInstance, ⟨fact37, fact38⟩, realises26⟩
-- 0011011000001100000000000000: product(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact72, fact80, fact86, fact92, fact96, fact100, fact101, fact108, fact111, fact114, fact115, fact110, fact121, fact126, fact129, fact130, fact133, fact135, fact137, fact140, fact144, fact147, fact152, fact153, fact159, fact163, fact166, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (12396 : Nat).testBit i.val) :=
  Core.mk_realises 12396 (dec_false fact72) (dec_false fact80) (dec_true fact86) (dec_true fact92) (dec_false fact96) (dec_true fact100) (dec_true fact101) (dec_false fact108) (dec_false fact111) (dec_false fact114) (dec_false fact115) (dec_false fact110) (dec_true fact121) (dec_true fact126) (dec_false fact129) (dec_false fact130) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact140) (dec_false fact144) (dec_false fact147) (dec_false fact152) (dec_false fact153) (dec_false fact159) (dec_false fact163) (dec_false fact166) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12396 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact173, fact128⟩, realises38⟩
-- 0000000011111100000010000110: product(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact177, fact179, fact185, fact186, fact189, fact193, fact197, fact198, fact207, fact215, fact220, fact221, fact225, fact228, fact230, fact233, fact239, fact238, fact241, fact243, fact249, fact252, fact256, fact258, fact260, fact262, fact206, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  Core.mk_realises 101728000 (dec_false fact177) (dec_false fact179) (dec_false fact185) (dec_false fact186) (dec_false fact189) (dec_false fact193) (dec_false fact197) (dec_false fact198) (dec_true fact207) (dec_true fact215) (dec_true fact220) (dec_true fact221) (dec_true fact225) (dec_true fact228) (dec_false fact230) (dec_false fact233) (dec_false fact239) (dec_false fact238) (dec_false fact241) (dec_false fact243) (dec_true fact249) (dec_false fact252) (dec_false fact256) (dec_false fact258) (dec_false fact260) (dec_true fact262) (dec_true fact206) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101728000 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact266, fact229⟩, realises45⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact274, fact277, fact278, fact288, fact292, fact294, fact295, fact296, fact299, fact302, fact304, fact298, fact307, fact311, fact305, fact312, fact314, fact315, fact317, fact319, fact324, fact333, fact337, fact339, fact345, fact348, fact350, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact274) (dec_false fact277) (dec_false fact278) (dec_true fact288) (dec_false fact292) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact299) (dec_false fact302) (dec_false fact304) (dec_false fact298) (dec_false fact307) (dec_true fact311) (dec_true fact305) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact319) (dec_false fact324) (dec_false fact333) (dec_false fact337) (dec_false fact339) (dec_false fact345) (dec_false fact348) (dec_false fact350) (dec_true fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact355, fact306⟩, realises57⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact357, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact380, fact382, fact383, fact379, fact386, fact387, fact391, fact392, fact395, fact399, fact400, fact403, fact407, fact410, fact413, fact414, fact415, fact419, fact420, fact423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact380) (dec_false fact382) (dec_false fact383) (dec_false fact379) (dec_true fact386) (dec_true fact387) (dec_false fact391) (dec_false fact392) (dec_false fact395) (dec_false fact399) (dec_false fact400) (dec_true fact403) (dec_true fact407) (dec_false fact410) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact419) (dec_false fact420) (dec_false fact423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact425, fact390⟩, realises60⟩
-- 0011000011111100000110000110: product(fort-uncountable, fort-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) := ⟨fact429, fact433, fact435, fact439, fact441, fact445, fact447, fact448, fact450, fact451, fact456, fact457, fact459, fact462, fact464, fact467, fact472, fact471, fact474, fact476, fact478, fact481, fact484, fact486, fact489, fact490, fact449, fact493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  Core.mk_realises 102252300 (dec_false fact429) (dec_false fact433) (dec_true fact435) (dec_true fact439) (dec_false fact441) (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_true fact450) (dec_true fact451) (dec_true fact456) (dec_true fact457) (dec_true fact459) (dec_true fact462) (dec_false fact464) (dec_false fact467) (dec_false fact472) (dec_false fact471) (dec_false fact474) (dec_true fact476) (dec_true fact478) (dec_false fact481) (dec_false fact484) (dec_false fact486) (dec_false fact489) (dec_true fact490) (dec_true fact449) (dec_false fact493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (102252300 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), inferInstance, ⟨fact494, fact463⟩, realises63⟩
-- 0000000000000010000011100000: stone-cech-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Countable TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space)) := ⟨fact497, fact500, fact503, fact495, fact505, fact499, fact498, fact506, fact510, fact514, fact517, fact518, fact513, fact512, fact516, fact519, fact521, fact520, fact522, fact523, fact527, fact507, fact515, fact528, fact504, fact530, fact529, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow (TopologyByExample.StoneCechUncountable.Space) = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  Core.mk_realises 7356416 (dec_false fact497) (dec_false fact500) (dec_false fact503) (dec_false fact495) (dec_false fact505) (dec_false fact499) (dec_false fact498) (dec_false fact506) (dec_false fact510) (dec_false fact514) (dec_false fact517) (dec_false fact518) (dec_false fact513) (dec_false fact512) (dec_true fact516) (dec_false fact519) (dec_false fact521) (dec_false fact520) (dec_false fact522) (dec_false fact523) (dec_true fact527) (dec_true fact507) (dec_true fact515) (dec_false fact528) (dec_false fact504) (dec_false fact530) (dec_false fact529) (dec_false fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechUncountable.Space), inferInstance, ⟨fact501, fact502⟩, realises71⟩
-- 0001000000000010000000000000: sum(beta-half-line-identified-pair, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), @OrderTopology ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)))) := ⟨fact537, fact541, fact544, fact547, fact551, fact540, fact552, fact554, fact558, fact561, fact563, fact564, fact565, fact568, fact569, fact572, fact574, fact575, fact577, fact579, fact583, fact585, fact586, fact588, fact589, fact592, fact593, fact594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow ((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)) = (fun i ↦ (16392 : Nat).testBit i.val) :=
  Core.mk_realises 16392 (dec_false fact537) (dec_false fact541) (dec_false fact544) (dec_true fact547) (dec_false fact551) (dec_false fact540) (dec_false fact552) (dec_false fact554) (dec_false fact558) (dec_false fact561) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact568) (dec_true fact569) (dec_false fact572) (dec_false fact574) (dec_false fact575) (dec_false fact577) (dec_false fact579) (dec_false fact583) (dec_false fact585) (dec_false fact586) (dec_false fact588) (dec_false fact589) (dec_false fact592) (dec_false fact593) (dec_false fact594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineIdentifiedPair.Space) ⊕ (Bool)), inferInstance, ⟨fact595, fact596⟩, realises74⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact597, fact599, fact600, fact601, fact602, fact598, fact603, fact604, fact607, fact608, fact610, fact612, fact615, fact616, fact625, fact626, fact629, fact630, fact631, fact637, fact644, fact645, fact646, fact648, fact649, fact652, fact653, fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false fact597) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact598) (dec_false fact603) (dec_false fact604) (dec_false fact607) (dec_false fact608) (dec_false fact610) (dec_true fact612) (dec_true fact615) (dec_true fact616) (dec_false fact625) (dec_false fact626) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact637) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact648) (dec_false fact649) (dec_false fact652) (dec_false fact653) (dec_false fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact655, fact657⟩, realises114⟩
-- 0001000000011100000010000000: sum(lexicographic-cube-kappa, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact658, fact660, fact661, fact668, fact669, fact659, fact670, fact671, fact672, fact673, fact674, fact677, fact679, fact680, fact683, fact684, fact685, fact689, fact690, fact691, fact696, fact697, fact698, fact701, fact702, fact703, fact704, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false fact658) (dec_false fact660) (dec_false fact661) (dec_true fact668) (dec_false fact669) (dec_false fact659) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact677) (dec_true fact679) (dec_true fact680) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact718, fact719⟩, realises127⟩
-- 0011011111111101111000000001: uniform-cone(double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) := ⟨fact722, fact725, fact728, fact734, fact737, fact738, fact740, fact724, fact741, fact744, fact748, fact749, fact752, fact753, fact755, fact760, fact768, fact769, fact770, fact774, fact778, fact784, fact785, fact787, fact788, fact790, fact792, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  Core.mk_realises 134725612 (dec_false fact722) (dec_false fact725) (dec_true fact728) (dec_true fact734) (dec_false fact737) (dec_true fact738) (dec_true fact740) (dec_true fact724) (dec_true fact741) (dec_true fact744) (dec_true fact748) (dec_true fact749) (dec_true fact752) (dec_true fact753) (dec_false fact755) (dec_true fact760) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_false fact774) (dec_false fact778) (dec_false fact784) (dec_false fact785) (dec_false fact787) (dec_false fact788) (dec_false fact790) (dec_false fact792) (dec_true fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134725612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact772, fact773⟩, realises144⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact796, fact813, fact815, fact817, fact818, fact812, fact821, fact824, fact826, fact828, fact830, fact832, fact837, fact838, fact843, fact846, fact848, fact850, fact853, fact854, fact855, fact862, fact863, fact871, fact872, fact873, fact874, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false fact796) (dec_false fact813) (dec_false fact815) (dec_false fact817) (dec_false fact818) (dec_false fact812) (dec_false fact821) (dec_false fact824) (dec_false fact826) (dec_false fact828) (dec_false fact830) (dec_true fact832) (dec_true fact837) (dec_true fact838) (dec_false fact843) (dec_false fact846) (dec_false fact848) (dec_true fact850) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact862) (dec_false fact863) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨fact876, fact857⟩, realises162⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
