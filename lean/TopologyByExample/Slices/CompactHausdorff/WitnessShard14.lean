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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := OnePoint TopologyByExample.OpenLongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp8 := OnePoint TopologyByExample.LongRay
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
private theorem fact3 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (Finite TopologyByExample.CompactFranklinRajagopalan) (SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan)) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(Finite (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Finite (sp1)) ↔ (Finite TopologyByExample.CompactFranklinRajagopalan) ∧ (Finite TopologyByExample.FranklinCompact.Space))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic3 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)) : T1Space TopologyByExample.FranklinRajagopalan)) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)) : (T1Space TopologyByExample.CompactFranklinRajagopalan) ↔ (T1Space TopologyByExample.FranklinRajagopalan))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic3 (T1Space TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)) : T1Space TopologyByExample.FranklinCompact.Space)) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : T1Space (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t1» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (T1Space (sp1)) ↔ (T1Space TopologyByExample.CompactFranklinRajagopalan) ∧ (T1Space TopologyByExample.FranklinCompact.Space))) fact7 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : NormalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (NormalSpace TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T1Space TopologyByExample.FranklinRajagopalan) → (NormalSpace TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (NormalSpace TopologyByExample.CompactFranklinRajagopalan)))) fact5 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : NormalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic34 (CompactSpace TopologyByExample.FranklinCompact.Space) (NormalSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinCompact.Space)) : NormalSpace TopologyByExample.FranklinCompact.Space)) fact13 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : NormalSpace (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (NormalSpace (sp1)) ↔ (NormalSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (NormalSpace TopologyByExample.FranklinCompact.Space))) fact12 fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) : ((PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) → (PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan)))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (PerfectlyNormalSpace (sp1)) ↔ (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(Countable (sp1)) :=
  propLogic162 (Countable (sp1)) (NormalSpace (sp1)) (PerfectlyNormalSpace (sp1)) (T1Space (sp1)) (fun _ _ _ ↦ («conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp1)) : PerfectlyNormalSpace (sp1))) fact10 fact15 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic6 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (Cardinal.mk (sp1) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact21 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic161 _ _ _ _ ((«conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)) : ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan)) ∧ ((WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan)))) fact11 fact5 fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic7 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space)) fact13 fact8 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.WeightAtMostContinuum (sp1)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space))) fact25 fact26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) : PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan)) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space))) fact31 fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)) : (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact35 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CountablyCompactSpace TopologyByExample.FranklinRajagopalan)) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact39 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) → (LindelofSpace TopologyByExample.FranklinRajagopalan)))) fact6 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(FirstCountableTopology (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FirstCountableTopology (sp1)) ↔ (FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) ∧ (FirstCountableTopology TopologyByExample.FranklinCompact.Space))) fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (FrechetUrysohnSpace (sp1)) ↔ (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space))) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(SequentialSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SequentialSpace (sp1)) ↔ (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (SequentialSpace TopologyByExample.FranklinCompact.Space))) fact48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CountablyTightSpace (sp1)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.RadialSpace (sp1)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan)) fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) : SeqCompactSpace TopologyByExample.FranklinCompact.Space)) fact13 fact8 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : SeqCompactSpace (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (SeqCompactSpace (sp1)) ↔ (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (SeqCompactSpace TopologyByExample.FranklinCompact.Space))) fact52 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (CompactSpace TopologyByExample.FranklinRajagopalan) (Finite TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogic12 (Finite TopologyByExample.FranklinRajagopalan) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan)) fact38 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan)) fact57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp1))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp1)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space)))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)) : ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (T2Space TopologyByExample.CompactFranklinRajagopalan)))) fact5 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic56 (TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (T2Space TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) : ¬(SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan))) fact60 fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic14 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) : ¬(Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) → (TopologyByExample.ContainsBetaNat (sp1))) ∧ ((TopologyByExample.ContainsBetaNat (sp1)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space)))) fact61 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (ParacompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)) : CompactSpace TopologyByExample.FranklinRajagopalan)) fact39 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) : ((TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) → (ParacompactSpace TopologyByExample.FranklinRajagopalan)))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp1)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space))) fact65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompletelyNormalSpace (sp1)) ↔ (CompletelyNormalSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space))) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) : TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan)) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp1)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space))) fact69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)) : (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan))) fact71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space))) fact72 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan)) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic19 (T2Space TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan)) fact5 fact75 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic91 _ _ _ ((«conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan)))) fact76 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic4 (CompactSpace TopologyByExample.FranklinCompact.Space) (ParacompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) : ParacompactSpace TopologyByExample.FranklinCompact.Space)) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space)) fact78 fact8 fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ZeroDimensionalSpace (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ZeroDimensionalSpace (sp1)) ↔ (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space))) fact77 fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 (Finite TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)) : Finite TopologyByExample.FranklinRajagopalan)) fact38 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan)) fact5 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) : ((ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) → (ExtremallyDisconnected TopologyByExample.FranklinRajagopalan)))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) ∧ (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space))) fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan)) : ((T1Space TopologyByExample.FranklinRajagopalan) → (CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan) → (T2Space TopologyByExample.FranklinRajagopalan)) ∧ ((T1Space TopologyByExample.FranklinRajagopalan) → (CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan)) ∧ ((T2Space TopologyByExample.FranklinRajagopalan) → (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) → (CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan)))) fact5 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan) (T2Space TopologyByExample.CompactFranklinRajagopalan) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactFranklinRajagopalan)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan))) fact85 fact60 fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.FSpace (sp1)) ↔ (TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space))) fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h143 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h142 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic1 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) h143 fact44
  exact h142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CompactFranklinRajagopalan) → (CompactSpace TopologyByExample.FranklinCompact.Space) → (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder)))) fact88 fact13 fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic1 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ («conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan)) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)) : (Countable TopologyByExample.CompactFranklinRajagopalan) ↔ (Countable TopologyByExample.FranklinRajagopalan))) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic33 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ («conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) : Countable TopologyByExample.CompactFranklinRajagopalan)) fact72 fact92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.DyadicSpace (sp1)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan)) fact35 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.EberleinCompactSpace (sp1)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) : FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan)) fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (TopologyByExample.CorsonCompactSpace (sp1)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(PreconnectedSpace (sp1)) :=
  have _h162 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  have _h163 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : ((PreconnectedSpace (sp1)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : CompactSpace (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (CompactSpace (sp1)) ↔ (CompactSpace TopologyByExample.CompactFranklinRajagopalan) ∧ (CompactSpace TopologyByExample.FranklinCompact.Space))) fact88 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : T2Space (sp1) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)) : (T2Space (sp1)) ↔ (T2Space TopologyByExample.CompactFranklinRajagopalan) ∧ (T2Space TopologyByExample.FranklinCompact.Space))) fact60 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic33 (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact102 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(Finite (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (Finite (sp0)) ↔ (Finite TopologyByExample.BetaHalfLineRemainder.Space) ∧ (Finite TopologyByExample.StoneCechUncountable.Space))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.SeparableSpace (sp0)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(Countable (sp0)) :=
  propLogic1 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp0)) : TopologicalSpace.SeparableSpace (sp0))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic30 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (Finite TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space)) fact110 fact111 fact102 fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (Cardinal.mk (sp0) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic25 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.WeightAtMostContinuum (sp0)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space))) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact111 fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space))) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact111 fact102 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(FirstCountableTopology (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (FirstCountableTopology (sp0)) ↔ (FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) ∧ (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic3 (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : T1Space TopologyByExample.BetaHalfLineRemainder.Space)) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic34 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact111 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic76 (CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space))) fact110 fact124 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic12 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (T1Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact122 fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic77 (DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact126 fact127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (FrechetUrysohnSpace (sp0)) ↔ (FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space))) fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact112 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 (CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact130 fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(SequentialSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (SequentialSpace (sp0)) ↔ (SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (SequentialSpace TopologyByExample.StoneCechUncountable.Space))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CountablyTightSpace (sp0)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact111 fact102 fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.RadialSpace (sp0)) ↔ (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(SeqCompactSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (SeqCompactSpace (sp0)) ↔ (SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic34 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space)) fact139 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space))) fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic15 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp0))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp0)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)))) fact125 fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic13 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) → (TopologyByExample.ContainsBetaNat (sp0))) ∧ ((TopologyByExample.ContainsBetaNat (sp0)) → (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space)))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic3 (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact146 fact147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (PerfectlyNormalSpace (sp0)) ↔ (PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space))) fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact102 fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilyParacompactSpace (sp0)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space))) fact151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CompletelyNormalSpace (sp0)) ↔ (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp0)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic4 (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space)) fact157 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic41 (ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) (T2Space TopologyByExample.BetaHalfLineRemainder.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact156 fact102 fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space))) fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (ZeroDimensionalSpace (sp0)) ↔ (ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 (PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) (PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact157 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (ExtremallyDisconnected (sp0)) ↔ (ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic4 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space)) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : TopologyByExample.FSpace (sp0) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.FSpace (sp0)) ↔ (TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space))) fact110 fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h287 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h286 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) h287 fact150
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic23 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompactSpace TopologyByExample.StoneCechUncountable.Space) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompactSpace TopologyByExample.StoneCechUncountable.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) → (CompactSpace TopologyByExample.StoneCechUncountable.Space) → (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)))) fact111 fact168 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.DyadicSpace (sp0)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space))) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum)) fact172 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space)) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.EberleinCompactSpace (sp0)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic2 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (TopologyByExample.CorsonCompactSpace (sp0)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(PreconnectedSpace (sp0)) :=
  have _h300 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  have _h301 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : ((PreconnectedSpace (sp0)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : CompactSpace (sp0) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.BetaHalfLineRemainder.Space) ∧ (CompactSpace TopologyByExample.StoneCechUncountable.Space))) fact111 fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : T2Space (sp0) :=
  propLogic6 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (Y := (TopologyByExample.StoneCechUncountable.Space)) : (T2Space (sp0)) ↔ (T2Space TopologyByExample.BetaHalfLineRemainder.Space) ∧ (T2Space TopologyByExample.StoneCechUncountable.Space))) fact102 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (ℕ → Bool)) : Countable (ℕ → Bool))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(Finite (sp6)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (Finite (sp6)) ↔ (Finite (ℕ → Bool)) ∧ (Finite TopologyByExample.LexicographicSquare))) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologicalSpace.SeparableSpace (sp6)) ↔ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(Countable (sp6)) :=
  propLogic1 (Countable (sp6)) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp6)) : TopologicalSpace.SeparableSpace (sp6))) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1) : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum)) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum)) fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic95 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (Cardinal.mk (sp6) ≤ Cardinal.continuum) ↔ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact188 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : Finite Bool :=
  have h328 : Finite Bool := inferInstance
  let : Finite Bool := h328
  (by
    let X := Bool
    let h_finite := h328
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : SecondCountableTopology Bool :=
  propLogic4 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (Bool)) : SecondCountableTopology Bool)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic4 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum Bool)) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic4 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ («conditional_rule.countable-power-weight-at-most-c» (X := (Bool)) : TopologyByExample.WeightAtMostContinuum (ℕ → Bool))) fact194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h334 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h333 : CompactSpace TopologyByExample.LexicographicSquare := propLogic3 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h334 fact196
    exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h337 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h336 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h337 fact196
    exact h336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h338 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h335 : T2Space TopologyByExample.LexicographicSquare := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h338 fact198
    exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic7 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare)) fact197 fact199 fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.WeightAtMostContinuum (sp6)) ↔ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare))) fact195 fact200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 (CompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) fact197 fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologicalSpace.MetrizableSpace (sp6)) ↔ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare))) fact203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : FirstCountableTopology Bool :=
  propLogic3 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (Bool)) : FirstCountableTopology Bool)) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : FirstCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-first-countable» (X := (Bool)) : (FirstCountableTopology (ℕ → Bool)) ↔ (FirstCountableTopology Bool))) fact206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : FirstCountableTopology (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (FirstCountableTopology (sp6)) ↔ (FirstCountableTopology (ℕ → Bool)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare))) fact207 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic4 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)) : FrechetUrysohnSpace (ℕ → Bool))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)) : FrechetUrysohnSpace TopologyByExample.LexicographicSquare)) fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : FrechetUrysohnSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (FrechetUrysohnSpace (sp6)) ↔ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare))) fact210 fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : SequentialSpace (ℕ → Bool) :=
  propLogic4 (FrechetUrysohnSpace (ℕ → Bool)) (SequentialSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)) : SequentialSpace (ℕ → Bool))) fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)) : SequentialSpace TopologyByExample.LexicographicSquare)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : SequentialSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (SequentialSpace (sp6)) ↔ (SequentialSpace (ℕ → Bool)) ∧ (SequentialSpace TopologyByExample.LexicographicSquare))) fact213 fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : SecondCountableTopology (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-second-countable» (X := (Bool)) : (SecondCountableTopology (ℕ → Bool)) ↔ (SecondCountableTopology Bool))) fact193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)) : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool))) fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)) : TopologyByExample.CountablyTightSpace (ℕ → Bool))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare)) fact214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.CountablyTightSpace (sp6)) ↔ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare))) fact218 fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h379 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h378 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic4 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h379 fact221
    exact h378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare)) fact211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : TopologyByExample.RadialSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.RadialSpace (sp6)) ↔ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare))) fact222 fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : CompactSpace Bool :=
  propLogic3 (CompactSpace Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (Bool)) : CompactSpace Bool)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : Countable Bool :=
  propLogic3 (Countable Bool) (Finite Bool) (fun _ ↦ («conditional_rule.finite-implies-countable» (X := (Bool)) : Countable Bool)) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : SeqCompactSpace Bool :=
  propLogic35 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ («conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)) : SeqCompactSpace Bool)) fact225 fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : SeqCompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-sequentially-compact» (X := (Bool)) : (SeqCompactSpace (ℕ → Bool)) ↔ (SeqCompactSpace Bool))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)) : CountablyCompactSpace TopologyByExample.LexicographicSquare)) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h395 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h392 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h395 fact198 fact229
    exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : SeqCompactSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (SeqCompactSpace (sp6)) ↔ (SeqCompactSpace (ℕ → Bool)) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare))) fact228 fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic12 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool))) fact228 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) → (TopologyByExample.HasNontrivialConvergentSequence (sp6))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp6)) → (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∨ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare)))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h404 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h403 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h404 fact221
    exact h403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)) : ¬(CompletelyNormalSpace (ℕ → Bool)))) fact234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic14 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) : ¬(Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum))) fact190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : ((TopologyByExample.ContainsBetaNat (ℕ → Bool)) → (TopologyByExample.ContainsBetaNat (sp6))) ∧ ((TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) → (TopologyByExample.ContainsBetaNat (sp6))) ∧ ((TopologyByExample.ContainsBetaNat (sp6)) → (TopologyByExample.ContainsBetaNat (ℕ → Bool)) ∨ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)))) fact235 fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : SigmaCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicSquare)) : SigmaCompactSpace TopologyByExample.LexicographicSquare)) fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : LindelofSpace TopologyByExample.LexicographicSquare :=
  propLogic3 (LindelofSpace TopologyByExample.LexicographicSquare) (SigmaCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicSquare)) : LindelofSpace TopologyByExample.LexicographicSquare)) fact238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)) : ∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.LexicographicSquare) (LindelofSpace TopologyByExample.LexicographicSquare) (PerfectlyNormalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicSquare)) : HereditarilyLindelofSpace TopologyByExample.LexicographicSquare)) fact239 fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (PerfectlyNormalSpace (sp6)) ↔ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (PerfectlyNormalSpace TopologyByExample.LexicographicSquare))) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (Bool)) : TopologicalSpace.MetrizableSpace Bool)) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-metrizable» (X := (Bool)) : (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ↔ (TopologicalSpace.MetrizableSpace Bool))) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)) : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool))) fact245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h428 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h427 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic17 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h428 fact197 fact198 fact208
    exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.HereditarilyParacompactSpace (sp6)) ↔ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare))) fact246 fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h432 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h431 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h432 fact198
    exact h431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : CompletelyNormalSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (CompletelyNormalSpace (sp6)) ↔ (CompletelyNormalSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare))) fact234 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.HereditarilySeparableSpace (sp6)) ↔ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(Subsingleton Bool) :=
  have h441 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h441
  (by
    let X := Bool
    let h_nontrivial := h441
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic90 _ _ ((«conditional_rule.countable-power-scattered» (X := (Bool)) : ((TopologyByExample.ScatteredSpace (ℕ → Bool)) → (Subsingleton Bool)) ∧ ((Subsingleton Bool) → (TopologyByExample.ScatteredSpace (ℕ → Bool))))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.ScatteredSpace (sp6)) ↔ (TopologyByExample.ScatteredSpace (ℕ → Bool)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic70 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare)) fact257 fact258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic8 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ («conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare)) : LocallyPathConnectedSpace TopologyByExample.LexicographicSquare)) fact256 fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (ZeroDimensionalSpace (sp6)) ↔ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicSquare))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : T2Space Bool :=
  propLogic4 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Bool)) : T2Space Bool)) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : T2Space (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-t2» (X := (Bool)) : (T2Space (ℕ → Bool)) ↔ (T2Space Bool))) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic20 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)) : Finite (ℕ → Bool))) fact228 fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic21 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)) : TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool))) fact263 fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (ExtremallyDisconnected (sp6)) ↔ (ExtremallyDisconnected (ℕ → Bool)) ∧ (ExtremallyDisconnected TopologyByExample.LexicographicSquare))) fact265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ZeroDimensionalSpace Bool :=
  propLogic4 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)) : ZeroDimensionalSpace Bool)) fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : CompletelyRegularSpace Bool :=
  propLogic3 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)) : CompletelyRegularSpace Bool)) fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-completely-regular» (X := (Bool)) : (CompletelyRegularSpace (ℕ → Bool)) ↔ (CompletelyRegularSpace Bool))) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic22 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)))) fact269 fact263 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.FSpace (sp6)) ↔ (TopologyByExample.FSpace (ℕ → Bool)) ∧ (TopologyByExample.FSpace TopologyByExample.LexicographicSquare))) fact270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : CompactSpace (ℕ → Bool) :=
  propLogic88 _ _ ((«conditional_rule.countable-power-compact» (X := (Bool)) : (CompactSpace (ℕ → Bool)) ↔ (CompactSpace Bool))) fact225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h473 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.LexicographicSquare
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))
    have h470 : ∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder := propLogic101 (CompactSpace TopologyByExample.LexicographicSquare) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h473 fact272 fact197 fact221 fact198
    exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.DyadicSpace (sp6)) ↔ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare))) fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h479 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h478 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic121 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h479 fact257 fact198 fact184
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.EberleinCompactSpace (sp6)) ↔ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare))) fact276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (TopologyByExample.CorsonCompactSpace (sp6)) ↔ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare))) fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(PreconnectedSpace (sp6)) :=
  have _h485 : Nonempty (ℕ → Bool) := inferInstance
  have _h486 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : ((PreconnectedSpace (sp6)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : CompactSpace (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (CompactSpace (sp6)) ↔ (CompactSpace (ℕ → Bool)) ∧ (CompactSpace TopologyByExample.LexicographicSquare))) fact272 fact197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : T2Space (sp6) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)) : (T2Space (sp6)) ↔ (T2Space (ℕ → Bool)) ∧ (T2Space TopologyByExample.LexicographicSquare))) fact263 fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(Finite TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic148 (Finite TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space))) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(Countable TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic97 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (Countable TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact284 fact285 fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum)) fact284 fact285 fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic8 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact284 fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h511 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h510 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) h511 fact298
    exact h510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h515 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h512 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) h515 fact298 fact300
    exact h512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h518 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h517 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) h518 fact298
    exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space))) fact302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic3 (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact305 fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h529 : (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
      let : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h528 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic17 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) h529 fact284 fact298 fact288
    exact h528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic14 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space))) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact285 fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space) (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) (T2Space TopologyByExample.LexicographicIntervalCantor.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space))) fact313 fact285 fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
  have h542 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
  have h541 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := propLogic71 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) h542 fact298 fact293
  exact h541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic1 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1) : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum)) fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h550 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h549 : CompactSpace TopologyByExample.DoubleArrow := propLogic3 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h550 fact323
    exact h549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : T2Space TopologyByExample.DoubleArrow :=
  propLogic3 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)) : T2Space TopologyByExample.DoubleArrow)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic7 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (CompactSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow)) fact324 fact326 fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)) : SecondCountableTopology TopologyByExample.DoubleArrow)) fact328 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) : FrechetUrysohnSpace TopologyByExample.DoubleArrow)) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)) : SequentialSpace TopologyByExample.DoubleArrow)) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h565 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h564 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h565 fact323
    exact h564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h566 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h563 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic9 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h566 fact334 fact328
    exact h563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow)) fact335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow)) fact332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)) : CountablyCompactSpace TopologyByExample.DoubleArrow)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h573 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h570 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic11 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h573 fact334 fact338
    exact h570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : T1Space TopologyByExample.DoubleArrow :=
  propLogic3 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)) : T1Space TopologyByExample.DoubleArrow)) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic16 (DiscreteTopology TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)) : DiscreteTopology TopologyByExample.DoubleArrow)) fact333 fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow)) fact340 fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic14 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) : ¬(Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h586 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h585 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h586 fact324 fact334 fact331
    exact h585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic34 (CompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)) : NormalSpace TopologyByExample.DoubleArrow)) fact324 fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic127 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (NormalSpace TopologyByExample.DoubleArrow) (PerfectlyNormalSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 _ _ ↦ («conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : PerfectlyNormalSpace TopologyByExample.DoubleArrow)) fact345 fact330 fact346 fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h591 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h590 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic3 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h591 fact334
    exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic16 (Countable TopologyByExample.DoubleArrow) (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)) : Countable TopologyByExample.DoubleArrow)) fact349 fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) : TotallyDisconnectedSpace TopologyByExample.DoubleArrow)) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow)) fact324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic19 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ («conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) : ZeroDimensionalSpace TopologyByExample.DoubleArrow)) fact326 fact351 fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic42 (CompactSpace TopologyByExample.DoubleArrow) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (Finite TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) fact324 fact326 fact319 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)) : TopologyByExample.FSpace TopologyByExample.DoubleArrow)) fact354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic71 (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact331 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact330 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic21 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ («conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) : TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) fact328 fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := by
  have h611 : (PreconnectedSpace TopologyByExample.DoubleArrow) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (SecondCountableTopology TopologyByExample.DoubleArrow) := by
    clear * - 
    let X : Type _ := TopologyByExample.DoubleArrow
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.DoubleArrow := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.DoubleArrow)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.DoubleArrow)
  have h610 : ¬(PreconnectedSpace TopologyByExample.DoubleArrow) := propLogic162 (PreconnectedSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h611 fact328 fact334 fact318
  exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.CantorCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) fact361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(Finite (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (Finite (sp4)) ↔ (Finite TopologyByExample.CantorCubeTwoToC.Space) ∧ (Finite (Circle × Circle)))) fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic4 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : RegularSpace TopologyByExample.CantorCubeTwoToC.Space)) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic24 (RegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) fact366 fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.SeparableSpace (sp4)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (Circle × Circle)))) fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(Countable (sp4)) :=
  propLogic1 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp4)) : TopologicalSpace.SeparableSpace (sp4))) fact368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic32 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (Cardinal.mk (sp4) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.WeightAtMostContinuum (sp4)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)))) fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic32 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp4)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : CountablyCompactSpace Circle :=
  propLogic4 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (Circle)) : CountablyCompactSpace Circle)) fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)) : TopologyByExample.SigmaLocallyFiniteBase Circle)) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : SecondCountableTopology Circle :=
  propLogic34 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)) : SecondCountableTopology Circle)) fact381 fact383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : TopologicalSpace.SeparableSpace Circle :=
  propLogic4 (SecondCountableTopology Circle) (TopologicalSpace.SeparableSpace Circle) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (Circle)) : TopologicalSpace.SeparableSpace Circle)) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic123 (TopologicalSpace.SeparableSpace Circle) (TopologicalSpace.SeparableSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)) : TopologicalSpace.SeparableSpace (Circle × Circle))) fact385 fact385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)) : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact379 fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic4 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : T2Space TopologyByExample.CantorCubeTwoToC.Space)) fact378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact389 fact390 fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(FirstCountableTopology (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (FirstCountableTopology (sp4)) ↔ (FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) ∧ (FirstCountableTopology (Circle × Circle)))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic150 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact389 fact390 fact379 fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (FrechetUrysohnSpace (sp4)) ↔ (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (FrechetUrysohnSpace (Circle × Circle)))) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic31 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(SequentialSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (SequentialSpace (sp4)) ↔ (SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (SequentialSpace (Circle × Circle)))) fact396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CountablyTightSpace (sp4)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)))) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic150 (Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4) : Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) fact389 fact390 fact379 fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.RadialSpace (sp4)) ↔ (TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.RadialSpace (Circle × Circle)))) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic74 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space))) fact370 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(SeqCompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (SeqCompactSpace (sp4)) ↔ (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (SeqCompactSpace (Circle × Circle)))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic52 (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) (Finite TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space)) fact378 fact362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp4))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp4)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : TopologyByExample.ContainsBetaNat (sp4) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp4))) ∧ ((TopologyByExample.ContainsBetaNat (sp4)) → (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (Circle × Circle))))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (PerfectlyNormalSpace (sp4)) ↔ (PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (PerfectlyNormalSpace (Circle × Circle)))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) fact390 fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilyParacompactSpace (sp4)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)))) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (CompletelyNormalSpace (sp4)) ↔ (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (CompletelyNormalSpace (Circle × Circle)))) fact374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) fact395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilySeparableSpace (sp4)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)))) fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic97 (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) fact389 fact390 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp4)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : T2Space Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (Circle)) : T2Space Circle)) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic58 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)) : ∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) fact380 fact414 fact382 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h714 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h715 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic124 _ _ ((«conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)) : (ZeroDimensionalSpace (Circle × Circle)) ↔ (ZeroDimensionalSpace Circle) ∧ (ZeroDimensionalSpace Circle))) fact416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp4)) ↔ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) (T2Space TopologyByExample.CantorCubeTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space))) fact365 fact390 fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (ExtremallyDisconnected (sp4)) ↔ (ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) ∧ (ExtremallyDisconnected (Circle × Circle)))) fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.FSpace (sp4)) ↔ (TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.FSpace (Circle × Circle)))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : CompactSpace (Circle × Circle) :=
  propLogic123 (CompactSpace Circle) (CompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)) : CompactSpace (Circle × Circle))) fact380 fact380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h730 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h729 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) h730 fact374
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic136 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.CantorCubeTwoToC.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CantorCubeTwoToC.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.CantorCubeTwoToC.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)))) fact389 fact423 fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : TopologyByExample.DyadicSpace Circle :=
  propLogic34 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)) : TopologyByExample.DyadicSpace Circle)) fact380 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic123 (TopologyByExample.DyadicSpace Circle) (TopologyByExample.DyadicSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.DyadicSpace (Circle × Circle))) fact426 fact426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : TopologyByExample.DyadicSpace (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp4)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact378 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic24 (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ h2 ↦ («conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) fact379 fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp4)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CorsonCompactSpace (sp4)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (Circle × Circle)))) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(PreconnectedSpace (sp4)) :=
  have _h747 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have h749 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h749
  have h750 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h750
  have _h748 : Nonempty (Circle × Circle) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : ((PreconnectedSpace (sp4)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : CompactSpace (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (CompactSpace (sp4)) ↔ (CompactSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (CompactSpace (Circle × Circle)))) fact389 fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : T2Space (Circle × Circle) :=
  propLogic123 (T2Space Circle) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)) : T2Space (Circle × Circle))) fact414 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : T2Space (sp4) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)) : (T2Space (sp4)) ↔ (T2Space TopologyByExample.CantorCubeTwoToC.Space) ∧ (T2Space (Circle × Circle)))) fact390 fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic1 (Finite TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic1 (Countable TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic3 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T2Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic7 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space)) fact445 fact446 fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic4 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact450 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic3 (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : T1Space TopologyByExample.TodorcevicCorsonCompact.Space)) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic1 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic20 (DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact449 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T1Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact455 fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic14 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ¬(Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum))) fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact453 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact462 fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space)) fact446 fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic42 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) (Finite TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) fact445 fact446 fact439 fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h807 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h806 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic70 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) h807 fact444 fact448
  exact h806
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : ∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic1 (IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic21 (PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) (IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) : IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space)) fact465 fact471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) : SecondCountableTopology TopologyByExample.FortTwoToC.Space)) fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : ¬(Finite (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (Finite (sp5)) ↔ (Finite TopologyByExample.FortTwoToC.Space) ∧ (Finite (Circle × Circle)))) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space)) fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space TopologyByExample.FortTwoToC.Space)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space)) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace TopologyByExample.FortTwoToC.Space)) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic37 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact482 fact479 fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact479 fact481 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.SeparableSpace (sp5)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.SeparableSpace (Circle × Circle)))) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(Countable (sp5)) :=
  propLogic1 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp5)) : TopologicalSpace.SeparableSpace (sp5))) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (Cardinal.mk (sp5) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) ∧ (Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum))) fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.WeightAtMostContinuum (sp5)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WeightAtMostContinuum (Circle × Circle)))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space)) : Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum)) fact482 fact479 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologicalSpace.MetrizableSpace (sp5)) ↔ (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologicalSpace.MetrizableSpace (Circle × Circle)))) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : SeqCompactSpace TopologyByExample.FortTwoToC.Space)) fact482 fact479 fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic103 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ («conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4) : TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space)) fact482 fact479 fact493 fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(FirstCountableTopology (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (FirstCountableTopology (sp5)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space) ∧ (FirstCountableTopology (Circle × Circle)))) fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : FirstCountableTopology Circle :=
  propLogic3 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (Circle)) : FirstCountableTopology Circle)) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : FirstCountableTopology (Circle × Circle) :=
  propLogic123 (FirstCountableTopology Circle) (FirstCountableTopology (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)) : FirstCountableTopology (Circle × Circle))) fact497 fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic4 (FirstCountableTopology (Circle × Circle)) (FrechetUrysohnSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)) : FrechetUrysohnSpace (Circle × Circle))) fact498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : FrechetUrysohnSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (FrechetUrysohnSpace (sp5)) ↔ (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) ∧ (FrechetUrysohnSpace (Circle × Circle)))) fact480 fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : SequentialSpace TopologyByExample.FortTwoToC.Space)) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : FrechetUrysohnSpace Circle :=
  propLogic4 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)) : FrechetUrysohnSpace Circle)) fact497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : SequentialSpace Circle :=
  propLogic4 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)) : SequentialSpace Circle)) fact502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : SequentialSpace (Circle × Circle) :=
  propLogic125 _ _ _ _ _ ((«conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)) : ((SequentialSpace Circle) → (CompactSpace Circle) → (T2Space Circle) → (FirstCountableTopology Circle) → (SequentialSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (FirstCountableTopology Circle) → (SequentialSpace Circle) → (SequentialSpace (Circle × Circle))))) fact380 fact414 fact497 fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : SequentialSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (SequentialSpace (sp5)) ↔ (SequentialSpace TopologyByExample.FortTwoToC.Space) ∧ (SequentialSpace (Circle × Circle)))) fact501 fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)) : TopologyByExample.HereditarilySeparableSpace Circle)) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic3 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)) : TopologyByExample.CountablyTightSpace Circle)) fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic126 _ _ _ _ ((«conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))) ∧ ((CompactSpace Circle) → (T2Space Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace Circle) → (TopologyByExample.CountablyTightSpace (Circle × Circle))))) fact380 fact414 fact508 fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CountablyTightSpace (sp5)) ↔ (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CountablyTightSpace (Circle × Circle)))) fact506 fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic4 (FrechetUrysohnSpace (Circle × Circle)) (TopologyByExample.RadialSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)) : TopologyByExample.RadialSpace (Circle × Circle))) fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : TopologyByExample.RadialSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.RadialSpace (sp5)) ↔ (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.RadialSpace (Circle × Circle)))) fact481 fact511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : SeqCompactSpace Circle :=
  propLogic11 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ («conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)) : SeqCompactSpace Circle)) fact503 fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : SeqCompactSpace (Circle × Circle) :=
  propLogic123 (SeqCompactSpace Circle) (SeqCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)) : SeqCompactSpace (Circle × Circle))) fact513 fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : SeqCompactSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (SeqCompactSpace (sp5)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (SeqCompactSpace (Circle × Circle)))) fact493 fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic12 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space)) fact493 fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic89 _ _ _ ((«conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle)) → (TopologyByExample.HasNontrivialConvergentSequence (sp5))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (sp5)) → (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle))))) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space)) fact518 fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(CompletelyNormalSpace TopologyByExample.FortTwoToC.Space))) fact519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic56 (TopologyByExample.ContainsBetaNat (Circle × Circle)) (SeqCompactSpace (Circle × Circle)) (T2Space (Circle × Circle)) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)) : ¬(SeqCompactSpace (Circle × Circle)))) fact435 fact514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic99 _ _ _ ((«conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (Circle × Circle)) → (TopologyByExample.ContainsBetaNat (sp5))) ∧ ((TopologyByExample.ContainsBetaNat (sp5)) → (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) ∨ (TopologyByExample.ContainsBetaNat (Circle × Circle))))) fact520 fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CountablyCompactSpace TopologyByExample.FortTwoToC.Space)) fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)) fact523 fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (PerfectlyNormalSpace (sp5)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (PerfectlyNormalSpace (Circle × Circle)))) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic123 (TopologicalSpace.MetrizableSpace Circle) (TopologicalSpace.MetrizableSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)) : TopologicalSpace.MetrizableSpace (Circle × Circle))) fact382 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)) (TopologicalSpace.MetrizableSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)) : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle))) fact526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilyParacompactSpace (sp5)) ↔ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilyParacompactSpace (Circle × Circle)))) fact518 fact527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : PerfectlyNormalSpace Circle :=
  propLogic4 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)) : PerfectlyNormalSpace Circle)) fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic128 _ _ _ _ _ ((«conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)) : ((CompactSpace Circle) → (T2Space Circle) → (PerfectlyNormalSpace Circle) → (CompactSpace Circle) → (T2Space Circle) → (PerfectlyNormalSpace Circle) → (SecondCountableTopology Circle) → (PerfectlyNormalSpace (Circle × Circle))))) fact380 fact414 fact529 fact380 fact414 fact529 fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic3 (CompletelyNormalSpace (Circle × Circle)) (PerfectlyNormalSpace (Circle × Circle)) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)) : CompletelyNormalSpace (Circle × Circle))) fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : CompletelyNormalSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (CompletelyNormalSpace (sp5)) ↔ (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) ∧ (CompletelyNormalSpace (Circle × Circle)))) fact519 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space)) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.HereditarilySeparableSpace (sp5)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.HereditarilySeparableSpace (Circle × Circle)))) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : ¬(DiscreteTopology Circle) :=
  propLogic24 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (Circle)) : Finite Circle)) fact380 fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic16 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)) : DiscreteTopology Circle)) fact535 fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h936 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h937 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic124 _ _ ((«conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)) : (TopologyByExample.ScatteredSpace (Circle × Circle)) ↔ (TopologyByExample.ScatteredSpace Circle) ∧ (TopologyByExample.ScatteredSpace Circle))) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.ScatteredSpace (sp5)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.ScatteredSpace (Circle × Circle)))) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic78 _ _ _ ((«conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (ZeroDimensionalSpace (sp5)) ↔ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (ZeroDimensionalSpace (Circle × Circle)))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)) : Finite TopologyByExample.FortTwoToC.Space)) fact493 fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space)) fact479 fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (ExtremallyDisconnected (sp5)) ↔ (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) ∧ (ExtremallyDisconnected (Circle × Circle)))) fact543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) : ParacompactSpace TopologyByExample.FortTwoToC.Space)) fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space)) fact545 fact479 fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)) : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space)) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space))) fact547 fact479 fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.FSpace (sp5)) ↔ (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.FSpace (Circle × Circle)))) fact548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h960 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h959 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic43 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h960 fact506 fact489
  exact h959
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic136 _ _ _ _ _ ((«conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (CompactSpace (Circle × Circle)) → (∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) → (∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder)))) fact482 fact423 fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)) : ∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic85 _ _ _ ((«conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.DyadicSpace (sp5)) ↔ (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DyadicSpace (Circle × Circle)))) fact552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic34 (CompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)) : TopologyByExample.EberleinCompactSpace Circle)) fact380 fact382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic123 (TopologyByExample.EberleinCompactSpace Circle) (TopologyByExample.EberleinCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.EberleinCompactSpace (Circle × Circle))) fact554 fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.EberleinCompactSpace (sp5)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.EberleinCompactSpace (Circle × Circle)))) fact477 fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic3 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.EberleinCompactSpace Circle) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)) : TopologyByExample.CorsonCompactSpace Circle)) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic123 (TopologyByExample.CorsonCompactSpace Circle) (TopologyByExample.CorsonCompactSpace (Circle × Circle)) (fun _ _ ↦ («conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)) : TopologyByExample.CorsonCompactSpace (Circle × Circle))) fact557 fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (TopologyByExample.CorsonCompactSpace (sp5)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CorsonCompactSpace (Circle × Circle)))) fact478 fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(PreconnectedSpace (sp5)) :=
  have _h979 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h981 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h981
  have h982 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h982
  have _h980 : Nonempty (Circle × Circle) := inferInstance
  propLogic44 _ ((«conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : ((PreconnectedSpace (sp5)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : CompactSpace (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (CompactSpace (sp5)) ↔ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace (Circle × Circle)))) fact482 fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : T2Space (sp5) :=
  propLogic95 _ _ _ ((«conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)) : (T2Space (sp5)) ↔ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space (Circle × Circle)))) fact479 fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic1 (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic1 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space)) fact565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic1 (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space)) fact569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum)) fact570 fact571 fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic7 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space)) fact570 fact571 fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact570 fact575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic10 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact580 fact570 fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic12 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space)) fact581 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic9 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact583 fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space))) fact584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic16 (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact587 fact588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic18 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ _ ↦ («conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) fact570 fact571 fact572 fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic20 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) fact581 fact566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic21 (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact571 fact593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic22 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space))) fact595 fact571 fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : ∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : ¬(IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : PreirreducibleSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic21 (PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) : IndiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space)) fact592 fact599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic28 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact601 fact602 fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : ¬(SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(SecondCountableTopology (sp2)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space)))) fact605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ¬(Finite (sp2)) :=
  propLogic1 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp2)) : SecondCountableTopology (sp2))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h1064 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h1063 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h1064 fact608
    exact h1063
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic38 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact602 fact609 fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologicalSpace.SeparableSpace (sp2)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space))) fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(Countable (sp2)) :=
  propLogic1 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp2)) : TopologicalSpace.SeparableSpace (sp2))) fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (Cardinal.mk (sp2) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum))) fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.WeightAtMostContinuum (sp2)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space))) fact614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologicalSpace.MetrizableSpace (sp2)) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h1078 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h1077 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic51 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h1078 fact608 fact604
  exact h1077
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(FirstCountableTopology (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (FirstCountableTopology (sp2)) ↔ (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space))) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic66 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ («conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact602 fact614 fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : SequentialSpace TopologyByExample.LexicographicCubeKappa.Space)) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((FrechetUrysohnSpace (sp2)) → (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(SequentialSpace (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (SequentialSpace (sp2)) ↔ (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space))) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h1092 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h1091 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic51 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h1092 fact608 fact604
  exact h1091
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic140 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (T2Space TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.CountablyTightSpace (sp2))) ∧ ((CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (T2Space TopologyByExample.LexicographicCubeKappa.Space) → (TopologyByExample.CountablyTightSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact601 fact602 fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.RadialSpace (sp2)) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic4 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h1100 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h1097 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) h1100 fact608 fact628
    exact h1097
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : SeqCompactSpace (sp2) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (SeqCompactSpace (sp2)) ↔ (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h1103 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp2)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h1108 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h1107 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic3 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h1108 fact608
    exact h1107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space))) fact632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.ContainsBetaNat (sp2)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space))) fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)) fact628 fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (PerfectlyNormalSpace (sp2)) ↔ (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space))) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : T2Space (sp2) :=
  propLogic4 (T2Space TopologyByExample.LexicographicCubeKappa.Space) (T2Space (sp2)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : T2Space (sp2))) fact602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((CompletelyNormalSpace (sp2)) → (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)))) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic33 (CompletelyNormalSpace (sp2)) (TopologyByExample.HereditarilyParacompactSpace (sp2)) (T2Space (sp2)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)) : CompletelyNormalSpace (sp2))) fact637 fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space)) fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp2)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space))) fact640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h1126 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.ScatteredSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1129 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((ZeroDimensionalSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h1133 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.FSpace (sp2)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic1 (ExtremallyDisconnected (sp2)) (TopologyByExample.FSpace (sp2)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)) : TopologyByExample.FSpace (sp2))) fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic148 (Finite TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space))) fact646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (Finite TopologyByExample.LexicographicCubeKappa.Space)))) fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic0 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp2)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp2)) : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic33 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ («conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum)) fact614 fact603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space)) fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.EberleinCompactSpace (sp2)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space))) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : (TopologyByExample.CorsonCompactSpace (sp2)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space))) fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp2)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : PreconnectedSpace (sp2) :=
  propLogic3 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp2)) : PreconnectedSpace (sp2))) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : CompactSpace (sp2) :=
  have _h1155 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic4 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CompactSpace (sp2)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) : CompactSpace (sp2))) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (SecondCountableTopology TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(SecondCountableTopology (sp7)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)) : ((SecondCountableTopology (sp7)) → (SecondCountableTopology TopologyByExample.OpenLongRay)))) fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(Finite (sp7)) :=
  propLogic1 (Finite (sp7)) (SecondCountableTopology (sp7)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp7)) : SecondCountableTopology (sp7))) fact660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic1 (Countable TopologyByExample.OpenLongRay) (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay)) fact658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : ¬(Countable (sp7)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)) : (Countable (sp7)) ↔ (Countable TopologyByExample.OpenLongRay))) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum)) fact664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) : (Cardinal.mk (sp7) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum))) fact665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : CompactSpace (sp7) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)) : ((CompactSpace (sp7)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1178 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1177 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) h1178 fact668
    exact h1177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : T2Space (sp7) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)) : ((T2Space (sp7)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T2Space (sp7)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (T2Space (sp7))))) fact669 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic7 (Cardinal.mk (sp7) ≤ Cardinal.continuum) (CompactSpace (sp7)) (T2Space (sp7)) (TopologyByExample.WeightAtMostContinuum (sp7)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp7)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (sp7))) fact667 fact671 fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : ((PerfectlyNormalSpace (sp7)) → (PerfectlyNormalSpace TopologyByExample.OpenLongRay)))) fact673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (sp7)) (PerfectlyNormalSpace (sp7)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (sp7)) : PerfectlyNormalSpace (sp7))) fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)) : (TopologicalSpace.SeparableSpace (sp7)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay))) fact658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 (T1Space TopologyByExample.OpenLongRay) (T2Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)) : T1Space TopologyByExample.OpenLongRay)) fact669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic24 (TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay) (LindelofSpace TopologyByExample.OpenLongRay) (ParacompactSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)) : ParacompactSpace TopologyByExample.OpenLongRay)) fact679 fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(FirstCountableTopology (sp7)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (FirstCountableTopology (sp7)) → (LindelofSpace TopologyByExample.OpenLongRay)))) fact678 fact681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : ¬(SequentialSpace (sp7)) := TopologyByExample.LongCircle.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic1 (FrechetUrysohnSpace (sp7)) (SequentialSpace (sp7)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7)) : SequentialSpace (sp7))) fact683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : TopologyByExample.RadialSpace (sp7) := TopologyByExample.CompactHausdorff.longCircle_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : SeqCompactSpace (sp7) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)) : ((FirstCountableTopology TopologyByExample.OpenLongRay) → (SeqCompactSpace (sp7))))) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic4 (FirstCountableTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)) : FrechetUrysohnSpace TopologyByExample.OpenLongRay)) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay)) fact690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic20 (DiscreteTopology TopologyByExample.OpenLongRay) (FrechetUrysohnSpace TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact689 fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic40 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) (T1Space TopologyByExample.OpenLongRay) (fun _ h2 ↦ («conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay)) fact678 fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence (sp7)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)) : TopologyByExample.HasNontrivialConvergentSequence (sp7))) fact693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1212 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1211 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) h1212 fact668
    exact h1211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : CompletelyNormalSpace (sp7) :=
  propLogic100 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)) : ((CompletelyNormalSpace TopologyByExample.OpenLongRay) → (T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyNormalSpace (sp7))))) fact695 fact669 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic14 (CompletelyNormalSpace (sp7)) (TopologyByExample.ContainsBetaNat (sp7)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp7)) : ¬(CompletelyNormalSpace (sp7)))) fact696
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (sp7)) → (ParacompactSpace TopologyByExample.OpenLongRay)))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic0 (TopologyByExample.CountablyTightSpace (sp7)) (TopologyByExample.HereditarilySeparableSpace (sp7)) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp7)) : TopologyByExample.CountablyTightSpace (sp7))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic16 (DiscreteTopology TopologyByExample.OpenLongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)) : DiscreteTopology TopologyByExample.OpenLongRay)) fact700 fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)) : (TopologyByExample.ScatteredSpace (sp7)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay))) fact701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 (PreconnectedSpace TopologyByExample.OpenLongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)) : PreconnectedSpace TopologyByExample.OpenLongRay)) fact703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 (IndiscreteTopology TopologyByExample.OpenLongRay) (PerfectlyNormalSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)) : PerfectlyNormalSpace TopologyByExample.OpenLongRay)) fact673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic8 (PreconnectedSpace TopologyByExample.OpenLongRay) (IndiscreteTopology TopologyByExample.OpenLongRay) (ZeroDimensionalSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)) : IndiscreteTopology TopologyByExample.OpenLongRay)) fact704 fact705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)) : ((ZeroDimensionalSpace (sp7)) → (ZeroDimensionalSpace TopologyByExample.OpenLongRay)))) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)) : ∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic24 (PreconnectedSpace TopologyByExample.OpenLongRay) (ExtremallyDisconnected TopologyByExample.OpenLongRay) (PreirreducibleSpace TopologyByExample.OpenLongRay) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)) : PreirreducibleSpace TopologyByExample.OpenLongRay)) fact704 fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)) : ((ExtremallyDisconnected (sp7)) → (ExtremallyDisconnected TopologyByExample.OpenLongRay)))) fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : CompletelyRegularSpace (sp7) :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)) : ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (sp7)) → (T2Space TopologyByExample.OpenLongRay)) ∧ ((T1Space TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (sp7)) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay)) ∧ ((T2Space TopologyByExample.OpenLongRay) → (WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay) → (CompletelyRegularSpace (sp7))))) fact669 fact670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic22 (CompletelyRegularSpace (sp7)) (TopologyByExample.FSpace (sp7)) (TopologyByExample.HasNontrivialConvergentSequence (sp7)) (T2Space (sp7)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp7)))) fact711 fact671 fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : TopologyByExample.ArcConnectedSpace (sp7) := TopologyByExample.LongCircle.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic4 (TopologyByExample.ArcConnectedSpace (sp7)) (TopologyByExample.PathPreconnectedSpace (sp7)) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (sp7)) : TopologyByExample.PathPreconnectedSpace (sp7))) fact713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : ¬(LocallyPathConnectedSpace (sp7)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h1244 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp7)) → (LocallyPathConnectedSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp7))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp7))
  have h1241 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic21 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (LocallyPathConnectedSpace (sp7)) (TopologyByExample.PathPreconnectedSpace (sp7)) h1244 fact714 fact715
  exact h1241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic0 (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp7)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp7)) : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (sp7)) (FrechetUrysohnSpace (sp7)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7)) : FrechetUrysohnSpace (sp7))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (sp7)) (TopologyByExample.EberleinCompactSpace (sp7)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)) : TopologyByExample.CorsonCompactSpace (sp7))) fact718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 (CompactSpace TopologyByExample.OpenLongRay) (CountablyCompactSpace TopologyByExample.OpenLongRay) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)) : CountablyCompactSpace TopologyByExample.OpenLongRay)) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : PreconnectedSpace (sp7) :=
  propLogic61 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)) : ((PreconnectedSpace TopologyByExample.OpenLongRay) → (CompactSpace TopologyByExample.OpenLongRay) ∨ (PreconnectedSpace (sp7))))) fact721 fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 (SecondCountableTopology TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : ¬(SecondCountableTopology (sp8)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)) : ((SecondCountableTopology (sp8)) → (SecondCountableTopology TopologyByExample.LongRay)))) fact725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : ¬(Finite (sp8)) :=
  propLogic1 (Finite (sp8)) (SecondCountableTopology (sp8)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp8)) : SecondCountableTopology (sp8))) fact726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic1 (Countable TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : ¬(Countable (sp8)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)) : (Countable (sp8)) ↔ (Countable TopologyByExample.LongRay))) fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1) : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum)) fact730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic46 _ _ ((«conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) : (Cardinal.mk (sp8) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum))) fact731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : CompactSpace (sp8) :=
  propLogic47 _ ((«conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)) : ((CompactSpace (sp8)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1276 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1275 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) h1276 fact734
    exact h1275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : T2Space (sp8) :=
  propLogic48 _ _ _ ((«conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)) : ((T2Space (sp8)) → (T2Space TopologyByExample.LongRay)) ∧ ((T2Space (sp8)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (T2Space (sp8))))) fact735 fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic7 (Cardinal.mk (sp8) ≤ Cardinal.continuum) (CompactSpace (sp8)) (T2Space (sp8)) (TopologyByExample.WeightAtMostContinuum (sp8)) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp8)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum (sp8))) fact733 fact737 fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)) : ((PerfectlyNormalSpace (sp8)) → (PerfectlyNormalSpace TopologyByExample.LongRay)))) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic1 (TopologicalSpace.MetrizableSpace (sp8)) (PerfectlyNormalSpace (sp8)) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)) : PerfectlyNormalSpace (sp8))) fact740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)) : (TopologicalSpace.SeparableSpace (sp8)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.LongRay))) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)) : (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : T1Space TopologyByExample.LongRay :=
  propLogic3 (T1Space TopologyByExample.LongRay) (T2Space TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)) : T1Space TopologyByExample.LongRay)) fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic3 (CountablyCompactSpace TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)) : CountablyCompactSpace TopologyByExample.LongRay)) fact745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic20 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (LindelofSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact746 fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(FirstCountableTopology (sp8)) :=
  propLogic50 _ _ _ ((«conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)) : ((T1Space TopologyByExample.LongRay) → (FirstCountableTopology (sp8)) → (LindelofSpace TopologyByExample.LongRay)))) fact744 fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(SequentialSpace (sp8)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic1 (FrechetUrysohnSpace (sp8)) (SequentialSpace (sp8)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (sp8)) : SequentialSpace (sp8))) fact750
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : ∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : ¬(TopologyByExample.CountablyTightSpace (sp8)) := by
  have h1298 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp8)) → (FirstCountableTopology (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp8) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp8))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp8))
  have h1297 : ¬(TopologyByExample.CountablyTightSpace (sp8)) := propLogic51 (TopologyByExample.CountablyTightSpace (sp8)) (FirstCountableTopology (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) h1298 fact752 fact749
  exact h1297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : TopologyByExample.RadialSpace (sp8) := by
  first
  | infer_instance
  |
    have h1300 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp8)) := by
      clear * - 
      let X : Type _ := sp8
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp8))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp8))
    have h1299 : TopologyByExample.RadialSpace (sp8) := propLogic4 (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (TopologyByExample.RadialSpace (sp8)) h1300 fact752
    exact h1299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : SeqCompactSpace (sp8) :=
  propLogic55 _ _ ((«conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)) : ((FirstCountableTopology TopologyByExample.LongRay) → (SeqCompactSpace (sp8))))) fact755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic0 (CompactSpace TopologyByExample.LongRay) (Finite TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogic12 (Finite TopologyByExample.LongRay) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay) (SeqCompactSpace TopologyByExample.LongRay) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay)) fact745 fact757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic3 (TopologyByExample.HasNontrivialConvergentSequence (sp8)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) : TopologyByExample.HasNontrivialConvergentSequence (sp8))) fact758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1312 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h1311 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) h1312 fact734
    exact h1311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : CompletelyNormalSpace (sp8) :=
  propLogic100 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)) : ((CompletelyNormalSpace TopologyByExample.LongRay) → (T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (CompletelyNormalSpace (sp8))))) fact760 fact735 fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic14 (CompletelyNormalSpace (sp8)) (TopologyByExample.ContainsBetaNat (sp8)) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp8)) : ¬(CompletelyNormalSpace (sp8)))) fact761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic20 (CompactSpace TopologyByExample.LongRay) (CountablyCompactSpace TopologyByExample.LongRay) (ParacompactSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)) : CompactSpace TopologyByExample.LongRay)) fact746 fact747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)) : ((TopologyByExample.HereditarilyParacompactSpace (sp8)) → (ParacompactSpace TopologyByExample.LongRay)))) fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) (TopologicalSpace.SeparableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.SeparableSpace TopologyByExample.LongRay)) fact724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)) : (TopologyByExample.HereditarilySeparableSpace (sp8)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay))) fact765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)) : PerfectlyNormalSpace TopologyByExample.LongRay)) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 (DiscreteTopology TopologyByExample.LongRay) (TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)) : TopologicalSpace.MetrizableSpace TopologyByExample.LongRay)) fact768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic16 (DiscreteTopology TopologyByExample.LongRay) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay) (TopologyByExample.ScatteredSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)) : DiscreteTopology TopologyByExample.LongRay)) fact767 fact769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic49 _ _ ((«conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)) : (TopologyByExample.ScatteredSpace (sp8)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.LongRay))) fact770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic3 (PreconnectedSpace TopologyByExample.LongRay) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)) : PreconnectedSpace TopologyByExample.LongRay)) fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 (IndiscreteTopology TopologyByExample.LongRay) (PerfectlyNormalSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)) : PerfectlyNormalSpace TopologyByExample.LongRay)) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic8 (PreconnectedSpace TopologyByExample.LongRay) (IndiscreteTopology TopologyByExample.LongRay) (ZeroDimensionalSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)) : IndiscreteTopology TopologyByExample.LongRay)) fact773 fact774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)) : ((ZeroDimensionalSpace (sp8)) → (ZeroDimensionalSpace TopologyByExample.LongRay)))) fact775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : ¬(PreirreducibleSpace TopologyByExample.LongRay) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace TopologyByExample.LongRay) (fun _ ↦ («conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)) : ∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic24 (PreconnectedSpace TopologyByExample.LongRay) (ExtremallyDisconnected TopologyByExample.LongRay) (PreirreducibleSpace TopologyByExample.LongRay) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LongRay)) : PreirreducibleSpace TopologyByExample.LongRay)) fact773 fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic45 _ _ ((«conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)) : ((ExtremallyDisconnected (sp8)) → (ExtremallyDisconnected TopologyByExample.LongRay)))) fact778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : CompletelyRegularSpace (sp8) :=
  propLogic118 _ _ _ _ ((«conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)) : ((T1Space TopologyByExample.LongRay) → (CompletelyRegularSpace (sp8)) → (T2Space TopologyByExample.LongRay)) ∧ ((T1Space TopologyByExample.LongRay) → (CompletelyRegularSpace (sp8)) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay)) ∧ ((T2Space TopologyByExample.LongRay) → (WeaklyLocallyCompactSpace TopologyByExample.LongRay) → (CompletelyRegularSpace (sp8))))) fact735 fact736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic22 (CompletelyRegularSpace (sp8)) (TopologyByExample.FSpace (sp8)) (TopologyByExample.HasNontrivialConvergentSequence (sp8)) (T2Space (sp8)) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp8)) : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp8)))) fact780 fact737 fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic0 (∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp8)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp8)) : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic1 (TopologyByExample.CorsonCompactSpace (sp8)) (FrechetUrysohnSpace (sp8)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)) : FrechetUrysohnSpace (sp8))) fact751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (sp8)) (TopologyByExample.EberleinCompactSpace (sp8)) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp8)) : TopologyByExample.CorsonCompactSpace (sp8))) fact783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : PreconnectedSpace (sp8) :=
  propLogic61 _ _ _ ((«conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)) : ((PreconnectedSpace TopologyByExample.LongRay) → (CompactSpace TopologyByExample.LongRay) ∨ (PreconnectedSpace (sp8))))) fact747 fact773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : ¬(SecondCountableTopology (sp3)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FortTwoToC.Space)) : ((SecondCountableTopology (sp3)) → (SecondCountableTopology TopologyByExample.FortTwoToC.Space)))) fact474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : ¬(Finite (sp3)) :=
  propLogic1 (Finite (sp3)) (SecondCountableTopology (sp3)) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (sp3)) : SecondCountableTopology (sp3))) fact786
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologicalSpace.SeparableSpace (sp3)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space))) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(Countable (sp3)) :=
  propLogic1 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (sp3)) : TopologicalSpace.SeparableSpace (sp3))) fact788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (Cardinal.mk (sp3) ≤ Cardinal.continuum) ↔ (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum))) fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.WeightAtMostContinuum (sp3)) ↔ (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologicalSpace.MetrizableSpace (sp3)) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)))) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) : (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))) fact494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : ¬(FirstCountableTopology (sp3)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) : (FirstCountableTopology (sp3)) ↔ (FirstCountableTopology TopologyByExample.FortTwoToC.Space))) fact489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.CorsonCompactSpace (sp3)) ↔ (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space))) fact478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : FrechetUrysohnSpace (sp3) :=
  propLogic4 (TopologyByExample.CorsonCompactSpace (sp3)) (FrechetUrysohnSpace (sp3)) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)) : FrechetUrysohnSpace (sp3))) fact795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : SequentialSpace (sp3) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FortTwoToC.Space)) : (SequentialSpace (sp3)) ↔ (SequentialSpace TopologyByExample.FortTwoToC.Space))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic158 _ _ _ _ ((«conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) : ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp3))) ∧ ((CompactSpace TopologyByExample.FortTwoToC.Space) → (T2Space TopologyByExample.FortTwoToC.Space) → (TopologyByExample.CountablyTightSpace (sp3)) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space)))) fact482 fact479 fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : TopologyByExample.RadialSpace (sp3) :=
  propLogic4 (FrechetUrysohnSpace (sp3)) (TopologyByExample.RadialSpace (sp3)) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)) : TopologyByExample.RadialSpace (sp3))) fact796
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : SeqCompactSpace (sp3) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (SeqCompactSpace (sp3)) ↔ (SeqCompactSpace TopologyByExample.FortTwoToC.Space))) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h1388 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic47 _ ((«conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.HasNontrivialConvergentSequence (sp3)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.ContainsBetaNat (sp3)) ↔ (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space))) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact803 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) : (PerfectlyNormalSpace (sp3)) ↔ (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space))) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact804 : T2Space (sp3) :=
  propLogic4 (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (sp3)) (fun _ ↦ («conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)) : T2Space (sp3))) fact479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact805 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic45 _ _ ((«conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) : ((CompletelyNormalSpace (sp3)) → (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space)))) fact524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact806 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic33 (CompletelyNormalSpace (sp3)) (TopologyByExample.HereditarilyParacompactSpace (sp3)) (T2Space (sp3)) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)) : CompletelyNormalSpace (sp3))) fact804 fact805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact807 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic94 _ _ ((«conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.HereditarilySeparableSpace (sp3)) ↔ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space))) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact808 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h1403 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.ScatteredSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact809 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1406 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) : ((ZeroDimensionalSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact810 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h1410 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic44 _ ((«conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.FSpace (sp3)) → False)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact811 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic1 (ExtremallyDisconnected (sp3)) (TopologyByExample.FSpace (sp3)) (fun _ ↦ («conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)) : TopologyByExample.FSpace (sp3))) fact810
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact812 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic139 _ _ ((«conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.FortTwoToC.Space)) : ((∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (Finite TopologyByExample.FortTwoToC.Space)))) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact813 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic0 (∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp3)) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (sp3)) : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact814 : TopologyByExample.EberleinCompactSpace (sp3) :=
  propLogic88 _ _ ((«conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) : (TopologyByExample.EberleinCompactSpace (sp3)) ↔ (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space))) fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact815 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic47 _ ((«conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)) : ((TopologyByExample.PathPreconnectedSpace (sp3)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact816 : PreconnectedSpace (sp3) :=
  propLogic3 (PreconnectedSpace (sp3)) (TopologyByExample.PathPreconnectedSpace (sp3)) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (sp3)) : PreconnectedSpace (sp3))) fact815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact817 : CompactSpace (sp3) :=
  have _h1424 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic4 (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (sp3)) (fun _ ↦ («conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)) : CompactSpace (sp3))) fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact818 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact819 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic0 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)) : FirstCountableTopology TopologyByExample.AlexandroffSquare)) fact818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact820 : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic1 (Finite TopologyByExample.AlexandroffSquare) (SecondCountableTopology TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)) : SecondCountableTopology TopologyByExample.AlexandroffSquare)) fact819
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact821 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact822 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)) : ∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact823 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogic1 (Countable TopologyByExample.AlexandroffSquare) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact824 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact825 : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic3 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum) (fun h1 ↦ («conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1) : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum)) fact824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact826 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact827 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact828 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic7 (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) (fun _ _ h3 ↦ («conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3) : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare)) fact826 fact827 fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact829 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (FirstCountableTopology TopologyByExample.AlexandroffSquare) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)) : FirstCountableTopology TopologyByExample.AlexandroffSquare)) fact818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact830 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact831 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare)) fact830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact832 : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)) : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare)) fact831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact833 : SequentialSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (SequentialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffSquare)) : SequentialSpace TopologyByExample.AlexandroffSquare)) fact832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact834 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) (SequentialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare)) fact833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact835 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare)) fact832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact836 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact837 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic12 (Finite TopologyByExample.AlexandroffSquare) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (fun _ h2 ↦ («conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare)) fact836 fact820
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact838 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic56 (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (SeqCompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)) : ¬(SeqCompactSpace TopologyByExample.AlexandroffSquare))) fact827 fact836
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact839 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact840 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) fact839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact841 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic33 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) fact827 fact839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact842 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)) : TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact843 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact844 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact845 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 (DiscreteTopology TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)) : LocallyConnectedSpace TopologyByExample.AlexandroffSquare)) fact844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact846 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic0 (DiscreteTopology TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)) : DiscreteTopology TopologyByExample.AlexandroffSquare)) fact845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact847 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic70 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) (Subsingleton TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)) : Subsingleton TopologyByExample.AlexandroffSquare)) fact843 fact846
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact848 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic4 (TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)) : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare)) fact843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact849 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)) : PreconnectedSpace TopologyByExample.AlexandroffSquare)) fact848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact850 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 (IndiscreteTopology TopologyByExample.AlexandroffSquare) (PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)) : PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) fact840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact851 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic8 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (IndiscreteTopology TopologyByExample.AlexandroffSquare) (ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)) : IndiscreteTopology TopologyByExample.AlexandroffSquare)) fact849 fact850
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact852 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 (PreirreducibleSpace TopologyByExample.AlexandroffSquare) (LocallyConnectedSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.AlexandroffSquare)) : LocallyConnectedSpace TopologyByExample.AlexandroffSquare)) fact844
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact853 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare) :=
  propLogic24 (PreconnectedSpace TopologyByExample.AlexandroffSquare) (ExtremallyDisconnected TopologyByExample.AlexandroffSquare) (PreirreducibleSpace TopologyByExample.AlexandroffSquare) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.AlexandroffSquare)) : PreirreducibleSpace TopologyByExample.AlexandroffSquare)) fact849 fact852
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact854 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic42 (CompactSpace TopologyByExample.AlexandroffSquare) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) (TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) (Finite TopologyByExample.AlexandroffSquare) (T2Space TopologyByExample.AlexandroffSquare) (fun _ _ _ h4 ↦ («conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4) : TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) fact826 fact827 fact820 fact838
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact855 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := by
  have h1481 : (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
  have h1480 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) h1481 fact839
  exact h1480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact856 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) :=
  propLogic0 (∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffSquare)) : ∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact857 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact858 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact859 : ¬(Subsingleton unitInterval) :=
  propLogic0 (Finite unitInterval) (Subsingleton unitInterval) (fun _ ↦ («conditional_rule.subsingleton-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact860 : ¬(Countable unitInterval) :=
  propLogic24 (TopologyByExample.ArcConnectedSpace unitInterval) (Countable unitInterval) (Subsingleton unitInterval) (fun _ _ ↦ («conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact858 fact859
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact861 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact862 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact863 : T2Space unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (T2Space unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-t2» (X := (unitInterval)) : T2Space unitInterval)) fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact864 : FirstCountableTopology unitInterval :=
  propLogic3 (FirstCountableTopology unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)) : FirstCountableTopology unitInterval)) fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact865 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic5 (Cardinal.mk unitInterval ≤ Cardinal.continuum) (CompactSpace unitInterval) (FirstCountableTopology unitInterval) (T2Space unitInterval) (fun _ _ _ ↦ («conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)) : Cardinal.mk unitInterval ≤ Cardinal.continuum)) fact861 fact863 fact864
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact866 : CountablyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (CountablyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-countably-compact» (X := (unitInterval)) : CountablyCompactSpace unitInterval)) fact861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact867 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)) : TopologyByExample.SigmaLocallyFiniteBase unitInterval)) fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact868 : SecondCountableTopology unitInterval :=
  propLogic34 (CountablyCompactSpace unitInterval) (SecondCountableTopology unitInterval) (TopologyByExample.SigmaLocallyFiniteBase unitInterval) (fun _ _ ↦ («conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)) : SecondCountableTopology unitInterval)) fact866 fact867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact869 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologyByExample.WeightAtMostContinuum unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)) : TopologyByExample.WeightAtMostContinuum unitInterval)) fact868
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact870 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic4 (SecondCountableTopology unitInterval) (TopologicalSpace.SeparableSpace unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-separable» (X := (unitInterval)) : TopologicalSpace.SeparableSpace unitInterval)) fact868
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact871 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic34 (CompactSpace unitInterval) (TopologyByExample.DyadicSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)) : TopologyByExample.DyadicSpace unitInterval)) fact861 fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact872 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace unitInterval) (fun _ ↦ («conditional_rule.dyadic-implies-ccc» (X := (unitInterval)) : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) fact871
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact873 : FrechetUrysohnSpace unitInterval :=
  propLogic4 (FirstCountableTopology unitInterval) (FrechetUrysohnSpace unitInterval) (fun _ ↦ («conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)) : FrechetUrysohnSpace unitInterval)) fact864
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact874 : SequentialSpace unitInterval :=
  propLogic4 (FrechetUrysohnSpace unitInterval) (SequentialSpace unitInterval) (fun _ ↦ («conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)) : SequentialSpace unitInterval)) fact873
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact875 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic3 (TopologyByExample.HereditarilySeparableSpace unitInterval) (SecondCountableTopology unitInterval) (fun _ ↦ («conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)) : TopologyByExample.HereditarilySeparableSpace unitInterval)) fact868
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact876 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic3 (TopologyByExample.CountablyTightSpace unitInterval) (TopologyByExample.HereditarilySeparableSpace unitInterval) (fun _ ↦ («conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)) : TopologyByExample.CountablyTightSpace unitInterval)) fact875
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact877 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact878 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h1517 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h1516 : TopologyByExample.RadialSpace unitInterval := propLogic4 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) h1517 fact877
    exact h1516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact879 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h1519 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h1518 : SeqCompactSpace unitInterval := propLogic11 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) h1519 fact877 fact866
    exact h1518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact880 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic52 (TopologyByExample.DyadicSpace unitInterval) (Finite unitInterval) (TopologyByExample.HasNontrivialConvergentSequence unitInterval) (fun _ h2 ↦ («conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2) : TopologyByExample.HasNontrivialConvergentSequence unitInterval)) fact871 fact857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact881 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h1524 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h1523 : CompletelyNormalSpace unitInterval := propLogic3 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) h1524 fact877
    exact h1523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact882 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic14 (CompletelyNormalSpace unitInterval) (TopologyByExample.ContainsBetaNat unitInterval) (fun _ ↦ («conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)) : ¬(CompletelyNormalSpace unitInterval))) fact881
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact883 : PerfectlyNormalSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (PerfectlyNormalSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)) : PerfectlyNormalSpace unitInterval)) fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact884 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic3 (TopologyByExample.HereditarilyParacompactSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)) : TopologyByExample.HereditarilyParacompactSpace unitInterval)) fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact885 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact886 : ¬(DiscreteTopology unitInterval) :=
  propLogic24 (CompactSpace unitInterval) (DiscreteTopology unitInterval) (Finite unitInterval) (fun _ _ ↦ («conditional_rule.discrete-compact-implies-finite» (X := (unitInterval)) : Finite unitInterval)) fact861 fact857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact887 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic16 (DiscreteTopology unitInterval) (TopologyByExample.LocallyArcConnectedSpace unitInterval) (TopologyByExample.ScatteredSpace unitInterval) (fun _ _ ↦ («conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)) : DiscreteTopology unitInterval)) fact885 fact886
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact888 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic4 (TopologyByExample.ArcConnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)) : TopologyByExample.PathPreconnectedSpace unitInterval)) fact858
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact889 : PreconnectedSpace unitInterval :=
  propLogic3 (PreconnectedSpace unitInterval) (TopologyByExample.PathPreconnectedSpace unitInterval) (fun _ ↦ («conditional_rule.path-connected-implies-connected» (X := (unitInterval)) : PreconnectedSpace unitInterval)) fact888
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact890 : ¬(PreirreducibleSpace unitInterval) :=
  propLogic21 (PreirreducibleSpace unitInterval) (Subsingleton unitInterval) (T2Space unitInterval) (fun _ _ ↦ («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (unitInterval)) : Subsingleton unitInterval)) fact863 fact859
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact891 : ¬(IndiscreteTopology unitInterval) :=
  propLogic0 (PreirreducibleSpace unitInterval) (IndiscreteTopology unitInterval) (fun _ ↦ («conditional_rule.indiscrete-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact890
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact892 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic8 (PreconnectedSpace unitInterval) (IndiscreteTopology unitInterval) (ZeroDimensionalSpace unitInterval) (fun _ _ ↦ («conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (unitInterval)) : IndiscreteTopology unitInterval)) fact889 fact891
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact893 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic24 (PreconnectedSpace unitInterval) (ExtremallyDisconnected unitInterval) (PreirreducibleSpace unitInterval) (fun _ _ ↦ («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (unitInterval)) : PreirreducibleSpace unitInterval)) fact889 fact890
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact894 : RegularSpace unitInterval :=
  propLogic4 (TopologicalSpace.MetrizableSpace unitInterval) (RegularSpace unitInterval) (fun _ ↦ («conditional_rule.metrizable-implies-regular» (X := (unitInterval)) : RegularSpace unitInterval)) fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact895 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic4 (CompactSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ ↦ («conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)) : WeaklyLocallyCompactSpace unitInterval)) fact861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact896 : CompletelyRegularSpace unitInterval :=
  propLogic9 (CompletelyRegularSpace unitInterval) (RegularSpace unitInterval) (WeaklyLocallyCompactSpace unitInterval) (fun _ _ ↦ («conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)) : CompletelyRegularSpace unitInterval)) fact894 fact895
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact897 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic22 (CompletelyRegularSpace unitInterval) (TopologyByExample.FSpace unitInterval) (TopologyByExample.HasNontrivialConvergentSequence unitInterval) (T2Space unitInterval) (fun _ _ _ ↦ («conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)) : ¬(TopologyByExample.HasNontrivialConvergentSequence unitInterval))) fact896 fact863 fact880
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact898 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic34 (CompactSpace unitInterval) (TopologyByExample.EberleinCompactSpace unitInterval) (TopologicalSpace.MetrizableSpace unitInterval) (fun _ _ ↦ («conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)) : TopologyByExample.EberleinCompactSpace unitInterval)) fact861 fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact899 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic3 (TopologyByExample.CorsonCompactSpace unitInterval) (TopologyByExample.EberleinCompactSpace unitInterval) (fun _ ↦ («conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)) : TopologyByExample.CorsonCompactSpace unitInterval)) fact898
-- 0011011000001100000110000000: sum(compact-franklin-rajagopalan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(Finite ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact4, fact19, fact23, fact27, fact29, fact33, fact37, fact43, fact46, fact49, fact50, fact51, fact55, fact59, fact63, fact18, fact66, fact68, fact70, fact73, fact80, fact84, fact87, fact90, fact94, fact96, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  Core.mk_realises 1585260 (dec_false fact4) (dec_false fact19) (dec_true fact23) (dec_true fact27) (dec_false fact29) (dec_true fact33) (dec_true fact37) (dec_false fact43) (dec_false fact46) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact55) (dec_true fact59) (dec_false fact63) (dec_false fact18) (dec_false fact66) (dec_false fact68) (dec_false fact70) (dec_true fact73) (dec_true fact80) (dec_false fact84) (dec_false fact87) (dec_false fact90) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact100, fact101⟩, realises58⟩
-- 0000000000000010000000100000: sum(beta-half-line-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(Finite ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact106, fact109, fact114, fact116, fact118, fact108, fact119, fact121, fact129, fact133, fact135, fact137, fact138, fact143, fact144, fact149, fact152, fact153, fact155, fact162, fact163, fact165, fact167, fact170, fact171, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  Core.mk_realises 4210688 (dec_false fact106) (dec_false fact109) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact108) (dec_false fact119) (dec_false fact121) (dec_false fact129) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact143) (dec_true fact144) (dec_false fact149) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_true fact167) (dec_false fact170) (dec_false fact171) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaHalfLineRemainder.Space) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact178, fact179⟩, realises67⟩
-- 0011000111111100110000010000: sum(cantor-set, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact182, fact186, fact191, fact201, fact204, fact185, fact205, fact209, fact212, fact215, fact220, fact224, fact231, fact233, fact237, fact242, fact248, fact250, fact252, fact255, fact261, fact266, fact271, fact273, fact274, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  Core.mk_realises 8601484 (dec_false fact182) (dec_false fact186) (dec_true fact191) (dec_true fact201) (dec_false fact204) (dec_false fact185) (dec_false fact205) (dec_true fact209) (dec_true fact212) (dec_true fact215) (dec_true fact220) (dec_true fact224) (dec_true fact231) (dec_true fact233) (dec_false fact237) (dec_false fact242) (dec_true fact248) (dec_true fact250) (dec_false fact252) (dec_false fact255) (dec_false fact261) (dec_false fact266) (dec_false fact271) (dec_true fact273) (dec_false fact274) (dec_false fact277) (dec_false fact278) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact280, fact281⟩, realises77⟩
-- 0011000111111100110010010000: lexicographic-interval-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(Countable TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space)) := ⟨fact283, fact287, fact289, fact290, fact293, fact294, fact291, fact288, fact295, fact296, fact297, fact299, fact301, fact282, fact303, fact307, fact308, fact302, fact309, fact286, fact310, fact312, fact314, fact298, fact292, fact316, fact315, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.LexicographicIntervalCantor.Space) = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  Core.mk_realises 9650060 (dec_false fact283) (dec_false fact287) (dec_true fact289) (dec_true fact290) (dec_false fact293) (dec_false fact294) (dec_false fact291) (dec_true fact288) (dec_true fact295) (dec_true fact296) (dec_true fact297) (dec_true fact299) (dec_true fact301) (dec_true fact282) (dec_false fact303) (dec_false fact307) (dec_true fact308) (dec_true fact302) (dec_false fact309) (dec_false fact286) (dec_true fact310) (dec_false fact312) (dec_false fact314) (dec_true fact298) (dec_false fact292) (dec_false fact316) (dec_false fact315) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicIntervalCantor.Space), inferInstance, ⟨fact284, fact285⟩, realises82⟩
-- 0011011111111101111010010000: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) ∧ (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (FrechetUrysohnSpace TopologyByExample.DoubleArrow) ∧ (SequentialSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) ∧ (SeqCompactSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow)) ∧ (PerfectlyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) ∧ (CompletelyNormalSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(ExtremallyDisconnected TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow)) ∧ (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow)) ∧ (¬(PreconnectedSpace TopologyByExample.DoubleArrow)) := ⟨fact319, fact320, fact322, fact327, fact329, fact328, fact330, fact331, fact332, fact333, fact336, fact337, fact339, fact343, fact344, fact347, fact345, fact348, fact335, fact350, fact353, fact355, fact354, fact334, fact356, fact357, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  Core.mk_realises 9945068 (dec_false fact319) (dec_false fact320) (dec_true fact322) (dec_true fact327) (dec_false fact329) (dec_true fact328) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_true fact336) (dec_true fact337) (dec_true fact339) (dec_true fact343) (dec_false fact344) (dec_true fact347) (dec_true fact345) (dec_true fact348) (dec_true fact335) (dec_false fact350) (dec_true fact353) (dec_false fact355) (dec_false fact354) (dec_true fact334) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9945068 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, ⟨fact324, fact326⟩, realises83⟩
-- 0000001000000110000000001000: sum(cantor-cube-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact363, fact369, fact372, fact373, fact377, fact368, fact388, fact392, fact394, fact397, fact398, fact400, fact402, fact404, fact405, fact406, fact408, fact409, fact411, fact413, fact418, fact421, fact422, fact425, fact428, fact430, fact432, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false fact363) (dec_false fact369) (dec_false fact372) (dec_false fact373) (dec_false fact377) (dec_false fact368) (dec_true fact388) (dec_false fact392) (dec_false fact394) (dec_false fact397) (dec_false fact398) (dec_false fact400) (dec_false fact402) (dec_true fact404) (dec_true fact405) (dec_false fact406) (dec_false fact408) (dec_false fact409) (dec_false fact411) (dec_false fact413) (dec_false fact418) (dec_false fact421) (dec_false fact422) (dec_false fact425) (dec_true fact428) (dec_false fact430) (dec_false fact432) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact434, fact436⟩, realises86⟩
-- 0011000011111100110010000010: todorcevic-corson-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space)) := ⟨fact439, fact442, fact443, fact447, fact448, fact441, fact440, fact437, fact449, fact450, fact451, fact452, fact454, fact459, fact460, fact461, fact462, fact463, fact464, fact456, fact465, fact466, fact467, fact468, fact469, fact470, fact444, fact472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (TopologyByExample.TodorcevicCorsonCompact.Space) = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  Core.mk_realises 68370188 (dec_false fact439) (dec_false fact442) (dec_true fact443) (dec_true fact447) (dec_false fact448) (dec_false fact441) (dec_false fact440) (dec_false fact437) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_true fact454) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_true fact463) (dec_false fact464) (dec_false fact456) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact444) (dec_false fact472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TodorcevicCorsonCompact.Space), inferInstance, ⟨fact445, fact446⟩, realises97⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact476, fact486, fact487, fact488, fact491, fact485, fact495, fact496, fact500, fact505, fact510, fact512, fact515, fact517, fact522, fact525, fact528, fact532, fact534, fact540, fact541, fact544, fact549, fact551, fact553, fact556, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact476) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact491) (dec_false fact485) (dec_false fact495) (dec_false fact496) (dec_true fact500) (dec_true fact505) (dec_true fact510) (dec_true fact512) (dec_true fact515) (dec_true fact517) (dec_false fact522) (dec_false fact525) (dec_true fact528) (dec_true fact532) (dec_false fact534) (dec_false fact540) (dec_false fact541) (dec_false fact544) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_true fact556) (dec_true fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact561, fact562⟩, realises101⟩
-- 0011000111111100110010000110: alexandroff-duplicate-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SequentialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) ∧ (¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space)) := ⟨fact566, fact567, fact573, fact574, fact576, fact564, fact563, fact572, fact577, fact578, fact579, fact580, fact581, fact582, fact585, fact589, fact583, fact584, fact590, fact591, fact592, fact594, fact596, fact597, fact575, fact568, fact569, fact600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow (TopologyByExample.AlexandroffDuplicateCantor.Space) = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  Core.mk_realises 101924748 (dec_false fact566) (dec_false fact567) (dec_true fact573) (dec_true fact574) (dec_false fact576) (dec_false fact564) (dec_false fact563) (dec_true fact572) (dec_true fact577) (dec_true fact578) (dec_true fact579) (dec_true fact580) (dec_true fact581) (dec_true fact582) (dec_false fact585) (dec_false fact589) (dec_true fact583) (dec_true fact584) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact594) (dec_false fact596) (dec_false fact597) (dec_false fact575) (dec_true fact568) (dec_true fact569) (dec_false fact600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924748 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicateCantor.Space), inferInstance, ⟨fact570, fact571⟩, realises109⟩
-- 0001000000001100000000000001: uniform-cone(lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) := ⟨fact607, fact612, fact613, fact615, fact617, fact611, fact619, fact620, fact623, fact624, fact626, fact627, fact630, fact631, fact634, fact636, fact639, fact638, fact641, fact642, fact643, fact645, fact644, fact648, fact649, fact652, fact653, fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  Core.mk_realises 134230024 (dec_false fact607) (dec_false fact612) (dec_false fact613) (dec_true fact615) (dec_false fact617) (dec_false fact611) (dec_false fact619) (dec_false fact620) (dec_false fact623) (dec_false fact624) (dec_false fact626) (dec_false fact627) (dec_true fact630) (dec_true fact631) (dec_false fact634) (dec_false fact636) (dec_false fact639) (dec_false fact638) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact645) (dec_false fact644) (dec_false fact648) (dec_false fact649) (dec_false fact652) (dec_false fact653) (dec_true fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact656, fact637⟩, realises120⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact661, fact663, fact666, fact672, fact675, fact676, fact677, fact682, fact684, fact683, fact685, fact686, fact688, fact694, fact697, fact674, fact698, fact696, fact699, fact702, fact707, fact710, fact712, fact716, fact717, fact719, fact718, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false fact661) (dec_false fact663) (dec_true fact666) (dec_true fact672) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact682) (dec_false fact684) (dec_false fact683) (dec_false fact685) (dec_true fact686) (dec_true fact688) (dec_true fact694) (dec_false fact697) (dec_false fact674) (dec_false fact698) (dec_true fact696) (dec_false fact699) (dec_false fact702) (dec_false fact707) (dec_false fact710) (dec_false fact712) (dec_false fact716) (dec_false fact717) (dec_false fact719) (dec_false fact718) (dec_true fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact667, fact671⟩, realises140⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact727, fact729, fact732, fact738, fact741, fact742, fact743, fact749, fact751, fact750, fact753, fact754, fact756, fact759, fact762, fact740, fact764, fact761, fact766, fact771, fact776, fact779, fact781, fact752, fact782, fact784, fact783, fact785⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact727) (dec_false fact729) (dec_true fact732) (dec_true fact738) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact749) (dec_false fact751) (dec_false fact750) (dec_false fact753) (dec_true fact754) (dec_true fact756) (dec_true fact759) (dec_false fact762) (dec_false fact740) (dec_false fact764) (dec_true fact761) (dec_false fact766) (dec_false fact771) (dec_false fact776) (dec_false fact779) (dec_false fact781) (dec_true fact752) (dec_false fact782) (dec_false fact784) (dec_false fact783) (dec_true fact785)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨fact733, fact737⟩, realises149⟩
-- 0000000011111100000000000111: uniform-cone(fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) := ⟨fact787, fact789, fact790, fact791, fact792, fact788, fact793, fact794, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact806, fact805, fact807, fact808, fact809, fact811, fact810, fact812, fact813, fact814, fact795, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  Core.mk_realises 234897152 (dec_false fact787) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact788) (dec_false fact793) (dec_false fact794) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact806) (dec_false fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact811) (dec_false fact810) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_true fact795) (dec_true fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact817, fact804⟩, realises155⟩
-- 0011000011111100000000000111: alexandroff-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(Finite TopologyByExample.AlexandroffSquare)) ∧ (¬(Countable TopologyByExample.AlexandroffSquare)) ∧ (Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.AlexandroffSquare)) ∧ (FrechetUrysohnSpace TopologyByExample.AlexandroffSquare) ∧ (SequentialSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare) ∧ (SeqCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare) ∧ (PreconnectedSpace TopologyByExample.AlexandroffSquare) := ⟨fact820, fact823, fact825, fact828, fact829, fact822, fact821, fact818, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact840, fact841, fact839, fact842, fact847, fact851, fact853, fact854, fact855, fact856, fact830, fact831, fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow (TopologyByExample.AlexandroffSquare) = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  Core.mk_realises 234897164 (dec_false fact820) (dec_false fact823) (dec_true fact825) (dec_true fact828) (dec_false fact829) (dec_false fact822) (dec_false fact821) (dec_false fact818) (dec_true fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact840) (dec_false fact841) (dec_false fact839) (dec_false fact842) (dec_false fact847) (dec_false fact851) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact830) (dec_true fact831) (dec_true fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (234897164 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffSquare), inferInstance, ⟨fact826, fact827⟩, realises156⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact857, fact860, fact865, fact869, fact862, fact870, fact872, fact864, fact873, fact874, fact876, fact878, fact879, fact880, fact882, fact883, fact884, fact881, fact875, fact887, fact892, fact893, fact897, fact877, fact871, fact898, fact899, fact889⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact857) (dec_false fact860) (dec_true fact865) (dec_true fact869) (dec_true fact862) (dec_true fact870) (dec_true fact872) (dec_true fact864) (dec_true fact873) (dec_true fact874) (dec_true fact876) (dec_true fact878) (dec_true fact879) (dec_true fact880) (dec_false fact882) (dec_true fact883) (dec_true fact884) (dec_true fact881) (dec_true fact875) (dec_false fact887) (dec_false fact892) (dec_false fact893) (dec_false fact897) (dec_true fact877) (dec_true fact871) (dec_true fact898) (dec_true fact899) (dec_true fact889)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact861, fact863⟩, realises161⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
