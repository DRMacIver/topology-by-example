/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalityBoundCoverage
import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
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
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h10 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : T1Space TopologyByExample.Helly.Space :=
  propLogic17 (T1Space TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h15 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space) (T1Space TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(SecondCountableTopology (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(Finite (sp1)) :=
  propLogic0 (Finite (sp1)) (SecondCountableTopology (sp1)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1))) fact10
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3)) fact14 fact2 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact2 fact13 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1))) fact17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact14 fact2 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 (Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4)) fact14 fact2 fact12 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : ¬(FirstCountableTopology (sp1)) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space))) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : FrechetUrysohnSpace (sp1) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact12 fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : SequentialSpace (sp1) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact30 fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact33 fact34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space))) fact28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : TopologyByExample.RadialSpace (sp1) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact13 fact36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact30 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space))) fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space))) fact31 fact41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : SeqCompactSpace (sp1) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact39 fact42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (Finite TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic12 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact14 fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic31 (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact30 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) (T1Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2)) fact3 fact46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic176 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact49 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space))) fact53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic177 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact51 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact38 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) fact5 fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic122 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact65 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic22 (ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact64 fact2 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : T2Space (sp1) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact2 fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) (TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact65 fact45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space))) fact72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic62 (ExtremallyDisconnected (sp1)) (T2Space (sp1)) (TotallySeparatedSpace (sp1)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1))) fact71 fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic36 (CompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) (Finite TopologyByExample.CompactSupercontinuumStar.Space) (T2Space TopologyByExample.CompactSupercontinuumStar.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4)) fact14 fact2 fact44 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic179 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h142 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h141 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) h142 fact61
  exact h141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic2 (∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp1)) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1))) fact25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space))) fact80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) fact82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) fact81 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) fact80 fact83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (PreconnectedSpace TopologyByExample.Helly.Space) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space))) fact89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : PreconnectedSpace (sp1) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact65 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : CompactSpace (sp1) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.Helly.Space))) fact4 fact7 fact14 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(Finite (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space))) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3)) fact102 fact99 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space))) fact99 fact101 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(Countable (sp5)) :=
  propLogic0 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space))) fact102 fact99 fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic87 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact102 fact99 fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic104 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4)) fact102 fact99 fact113 fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(FirstCountableTopology (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FirstCountableTopology TopologyByExample.LexicographicSquare) (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare))) fact117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : FrechetUrysohnSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact100 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space))) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare))) fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : SequentialSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact120 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space))) fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) (SequentialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact123 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare))) fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : TopologyByExample.RadialSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact101 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h232 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h231 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h232 fact128
    exact h231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h235 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h234 : CompactSpace TopologyByExample.LexicographicSquare := propLogic17 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) h235 fact128
    exact h234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (CountablyCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h237 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h230 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) h237 fact129 fact131
    exact h230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : SeqCompactSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact113 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2)) fact113 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic33 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space))) fact136 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space))) fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1)) fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic34 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare))) fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic19 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact138 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space))) fact143 fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h261 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h260 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic87 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h261 fact130 fact129 fact117
    exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : TopologyByExample.HereditarilyParacompactSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact136 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h265 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h264 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic17 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) h265 fact129
    exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : CompletelyNormalSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact137 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space))) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicSquare) (ParacompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare))) fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h276 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h275 : T2Space TopologyByExample.LexicographicSquare := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) h276 fact129
    exact h275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) :=
  propLogic61 (PreconnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicSquare))) fact155 fact156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.LexicographicSquare) (LocallyPathConnectedSpace TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.LexicographicSquare))) fact154 fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic22 (ParacompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (ZeroDimensionalSpace TopologyByExample.LexicographicSquare) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare))) fact152 fact153 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic39 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic39 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic71 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space))) fact113 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space))) fact99 fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic110 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space))) fact165 fact99 fact112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space))) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic78 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space))) fact167 fact99 fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h303 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h302 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h303 fact123 fact109
  exact h302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact102 fact130 fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic3 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := by
  have h314 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) → (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicSquare
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare := h1
    let : PreconnectedSpace TopologyByExample.LexicographicSquare := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)
  have h311 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) := propLogic131 (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) h314 fact155 fact129 fact175
  exact h311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic39 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic39 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(PreconnectedSpace (sp5)) :=
  have _h320 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h321 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : CompactSpace (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact102 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : T2Space (sp5) :=
  propLogic29 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact99 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic17 (T1Space TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare :=
  have _h332 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare) (T1Space TopologyByExample.LexicographicSquare) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicSquare))) fact183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(SecondCountableTopology (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(Finite (sp0)) :=
  propLogic0 (Finite (sp0)) (SecondCountableTopology (sp0)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0))) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0))) fact187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(FirstCountableTopology (sp0)) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : FrechetUrysohnSpace (sp0) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact12 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : SequentialSpace (sp0) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact30 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact33 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : TopologyByExample.RadialSpace (sp0) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact13 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : SeqCompactSpace (sp0) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact39 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic176 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic177 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact51 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : TopologyByExample.HereditarilyParacompactSpace (sp0) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact49 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : CompletelyNormalSpace (sp0) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact50 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : T2Space (sp0) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact2 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic62 (ExtremallyDisconnected (sp0)) (T2Space (sp0)) (TotallySeparatedSpace (sp0)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0))) fact207 fact208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic179 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h385 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp0)) → (FirstCountableTopology (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp0))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp0))
  have h384 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace (sp0)) (FirstCountableTopology (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) h385 fact196 fact193
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic2 (∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp0)) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0))) fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : PreconnectedSpace (sp0) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact65 fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : CompactSpace (sp0) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare))) fact4 fact184 fact14 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(Finite (sp9)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(Countable (sp9)) :=
  propLogic0 (Countable (sp9)) (TopologicalSpace.SeparableSpace (sp9)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp9))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(Cardinal.mk (sp9) ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.WeightAtMostContinuum (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(FirstCountableTopology (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : Finite Bool :=
  have h420 : Finite Bool := inferInstance
  let : Finite Bool := h420
  (by
    let X := Bool
    let h_finite := h420
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool))) fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : FirstCountableTopology (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-first-countable» (X := (Bool))) fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic11 (FirstCountableTopology (ℕ → Bool)) (FrechetUrysohnSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool))) fact230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : FrechetUrysohnSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact231 fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : SequentialSpace (ℕ → Bool) :=
  propLogic11 (FrechetUrysohnSpace (ℕ → Bool)) (SequentialSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool))) fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : SequentialSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact233 fact120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : SecondCountableTopology (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-second-countable» (X := (Bool))) fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool))) fact235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact237 fact123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h440 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h439 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic11 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) h440 fact239
    exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : TopologyByExample.RadialSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact240 fact101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : SeqCompactSpace Bool :=
  propLogic65 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool))) fact242 fact243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : SeqCompactSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-sequentially-compact» (X := (Bool))) fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : SeqCompactSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact245 fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2)) fact245 fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h459 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h458 : CompletelyNormalSpace (ℕ → Bool) := propLogic17 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) h459 fact239
    exact h458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic34 (CompletelyNormalSpace (ℕ → Bool)) (TopologyByExample.ContainsBetaNat (ℕ → Bool)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool))) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic128 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact250 fact138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-metrizable» (X := (Bool))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) (TopologicalSpace.MetrizableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool))) fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact256 fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : CompletelyNormalSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact249 fact137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(Subsingleton Bool) :=
  have h480 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h480
  (by
    let X := Bool
    let h_nontrivial := h480
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic125 _ _ («conditional_rule.countable-power-scattered» (X := (Bool))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic119 _ _ _ («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-zero-dimensional» (X := (Bool))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ZeroDimensionalSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact264 fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool))) fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : T2Space (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-t2» (X := (Bool))) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic71 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool))) fact245 fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic35 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool))) fact267 fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool))) fact263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-completely-regular» (X := (Bool))) fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic78 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool))) fact272 fact267 fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : CompactSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-compact» (X := (Bool))) fact242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact275 fact102 fact170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic112 _ _ _ («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool))) fact242 fact254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.EberleinCompactSpace Bool) (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool))) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact279 fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool))) fact278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool))) fact281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact282 fact98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(PreconnectedSpace (sp9)) :=
  have _h526 : Nonempty (ℕ → Bool) := inferInstance
  have _h527 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : CompactSpace (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact275 fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : T2Space (sp9) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact267 fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.TychonoffCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic2 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1)) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) (Countable TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic11 (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic15 (RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact298 fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 (RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact301 fact287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact299 fact298 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic165 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4)) fact299 fact298 fact303 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) (SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic165 (Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4)) fact299 fact298 fact303 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact290 fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic73 (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) (Finite TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2)) fact297 fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact298 fact294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic101 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) (SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact299 fact298 fact309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) (SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) (IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact314 fact315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 (Finite TopologyByExample.TychonoffCubeTwoToC.Space) (Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic35 (PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) (Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact298 fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) (ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) (PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact314 fact318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic16 (CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact299 fact298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic78 (CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) (T2Space TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact321 fact298 fact310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h598 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h597 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) h598 fact294
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2)) fact303 fact296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space))) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic17 (T1Space TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h608 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h607 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) h608 fact328 fact329
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(Finite TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic35 (Finite TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (T1Space TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact327 fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(Finite (sp3)) :=
  propLogic39 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h615 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h614 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) h615 fact334
    exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact333 fact335 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic29 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact341 fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact345 fact333 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h633 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h632 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic57 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h633 fact334 fact346
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(FirstCountableTopology (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic55 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (T2Space TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact333 fact341 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) (SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(SequentialSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h647 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h646 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic57 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h647 fact334 fact346
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic17 (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space) (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space) (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.RadialSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : TopologyByExample.RadialSpace (sp3) :=
  propLogic29 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact335 fact360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h661 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h658 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) h661 fact334 fact362
    exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space) (SequentialSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (SequentialSpace TopologyByExample.SineInsertionConstruction.Space) (SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact364 fact366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : SeqCompactSpace (sp3) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact363 fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic16 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact365 fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogic73 (TopologyByExample.DyadicSpace TopologyByExample.SineInsertionConstruction.Space) (Finite TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space) (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2)) fact370 fact331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic120 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h678 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h677 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic17 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h678 fact334
    exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic17 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic19 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact374 fact377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact362 fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h693 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h692 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic117 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) h693 fact345 fact334 fact346
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : CompletelyNormalSpace (sp3) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact373 fact376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact328 fact386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic62 (TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) (T1Space TopologyByExample.SineInsertionConstruction.Space) (TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact327 fact387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic39 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic77 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (T2Space TopologyByExample.SineInsertionConstruction.Space) (ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact365 fact390 fact369 fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic39 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact328 fact393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic39 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (CompactSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic15 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (RegularSpace TopologyByExample.SineInsertionConstruction.Space) (WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact396 fact397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 (SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space))) fact399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic121 (CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space) (∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) (TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3)) fact398 fact400 fact394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic39 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact345 fact365 fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact341 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic3 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(PreconnectedSpace (sp3)) :=
  have _h750 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  have _h751 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : CompactSpace (sp3) :=
  propLogic29 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact345 fact365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : T2Space (sp3) :=
  propLogic29 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.SineInsertionConstruction.Space))) fact333 fact390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space))) fact413 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(Finite (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic70 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne))) fact418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic112 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4))) fact420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic123 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact422 fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic52 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3)) fact425 fact413 fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h779 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h778 : T2Space TopologyByExample.OmegaOne := propLogic11 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h779 fact428
    exact h778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic69 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne))) fact429 fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic52 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3)) fact427 fact431 fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic123 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact426 fact432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space))) fact425 fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic70 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne))) fact417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (FirstCountableTopology TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(FirstCountableTopology (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : ¬(SequentialSpace (sp4)) :=
  propLogic112 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : T1Space TopologyByExample.OmegaOne :=
  propLogic17 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne))) fact429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1)) fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic71 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne))) fact447 fact448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne))) fact445 fact449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h809 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h800 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic57 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h809 fact444 fact450
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (SequentialSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space))) fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space))) fact454 fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic87 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space))) fact425 fact413 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic75 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne))) fact459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : SeqCompactSpace (sp4) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact458 fact460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic25 (Finite TopologyByExample.FranklinCompact.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space) (SeqCompactSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2)) fact458 fact415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space))) fact422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne))) fact423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic128 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact464 fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space))) fact413 fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne))) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic123 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact457 fact476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.FranklinCompact.Space) (ParacompactSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space))) fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic110 (ParacompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space))) fact478 fact413 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic65 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne))) fact475 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic66 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne))) fact429 fact480 fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic84 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne))) fact481 fact430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : ZeroDimensionalSpace (sp4) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact479 fact482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic36 (CompactSpace TopologyByExample.FranklinCompact.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (Finite TopologyByExample.FranklinCompact.Space) (T2Space TopologyByExample.FranklinCompact.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4)) fact425 fact413 fact415 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) (TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FranklinCompact.Space))) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h871 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h870 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) h871 fact467
  exact h870
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic139 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact425 fact427 fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space))) fact491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2)) fact492 fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) (FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space))) fact438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic119 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(PreconnectedSpace (sp4)) :=
  have _h886 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  have _h887 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : CompactSpace (sp4) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact425 fact427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : T2Space (sp4) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact413 fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic17 (T1Space TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar))) fact500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h898 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  propLogic17 (TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar) (T1Space TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic2 (FirstCountableTopology TopologyByExample.CompactUncountableStar) (SecondCountableTopology TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar))) fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(SecondCountableTopology (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ¬(Finite (sp2)) :=
  propLogic0 (Finite (sp2)) (SecondCountableTopology (sp2)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2))) fact505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar))) fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ¬(Countable (sp2)) :=
  propLogic0 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2))) fact509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact511 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic52 (Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3)) fact513 fact500 fact511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic52 (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicSquare) (T2Space TopologyByExample.LexicographicSquare) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h3 := h3)) fact130 fact153 fact140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact514 fact515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar))) fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(FirstCountableTopology (sp2)) :=
  propLogic174 _ _ _ _ _ («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic82 (CompactSpace TopologyByExample.CompactUncountableStar) (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar))) fact513 fact500 fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : FrechetUrysohnSpace (sp2) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact523 fact118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar))) fact523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : SequentialSpace (sp2) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact525 fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar))) fact525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact527 fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar))) fact523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : TopologyByExample.RadialSpace (sp2) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact529 fact126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (CompactSpace TopologyByExample.CompactUncountableStar) (CountablyCompactSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar))) fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic30 (CountablyCompactSpace TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (SeqCompactSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar))) fact525 fact531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : SeqCompactSpace (sp2) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact532 fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic0 (DiscreteTopology TopologyByExample.CompactUncountableStar) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar))) fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) :=
  propLogic31 (DiscreteTopology TopologyByExample.CompactUncountableStar) (SequentialSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactUncountableStar))) fact525 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactUncountableStar) (T1Space TopologyByExample.CompactUncountableStar) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2)) fact501 fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic176 _ _ _ _ _ («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar))) fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic177 _ _ _ _ _ («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact539 fact141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact522 fact146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : CompletelyNormalSpace (sp2) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact538 fact148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) (TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar))) fact508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogic31 (DiscreteTopology TopologyByExample.CompactUncountableStar) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CompactUncountableStar))) fact546 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar) (LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar))) fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.CompactUncountableStar) (LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar))) fact549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.CompactUncountableStar) (PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) (ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar))) fact550 fact517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : T2Space (sp2) :=
  propLogic102 _ _ _ _ _ («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact500 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic11 (TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar))) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic17 (PreconnectedSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar))) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic5 (PreconnectedSpace TopologyByExample.CompactUncountableStar) (DiscreteTopology TopologyByExample.CompactUncountableStar) (TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar))) fact556 fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic2 (TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) (TotallySeparatedSpace TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar))) fact557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic38 _ _ _ _ _ («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic62 (ExtremallyDisconnected (sp2)) (T2Space (sp2)) (TotallySeparatedSpace (sp2)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2))) fact553 fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogic0 (Finite TopologyByExample.CompactUncountableStar) (SecondCountableTopology TopologyByExample.CompactUncountableStar) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar))) fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogic36 (CompactSpace TopologyByExample.CompactUncountableStar) (TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) (TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) (Finite TopologyByExample.CompactUncountableStar) (T2Space TopologyByExample.CompactUncountableStar) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4)) fact513 fact500 fact561 fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic179 _ _ _ _ _ («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h1003 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp2)) → (FirstCountableTopology (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp2) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp2))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp2))
  have h1002 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace (sp2)) (FirstCountableTopology (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) h1003 fact528 fact521
  exact h1002
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic2 (∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace (sp2)) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2))) fact520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic178 _ _ _ _ _ («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : PreconnectedSpace (sp2) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact556 fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : CompactSpace (sp2) :=
  propLogic175 _ _ _ _ _ («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (TopologyByExample.LexicographicSquare))) fact502 fact184 fact513 fact130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : ¬(Finite (sp8)) :=
  propLogic3 _ _ _ («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : ¬(Countable (sp8)) :=
  propLogic0 (Countable (sp8)) (TopologicalSpace.SeparableSpace (sp8)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp8))) fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : T2Space Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : FirstCountableTopology Circle :=
  propLogic17 (FirstCountableTopology Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic67 (Cardinal.mk Circle ≤ Cardinal.continuum) (CompactSpace Circle) (FirstCountableTopology Circle) (T2Space Circle) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle))) fact576 fact578 fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1)) fact581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic29 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact580 fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : CountablyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (CountablyCompactSpace Circle) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle))) fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : SecondCountableTopology Circle :=
  propLogic16 (CountablyCompactSpace Circle) (SecondCountableTopology Circle) (TopologyByExample.SigmaLocallyFiniteBase Circle) (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle))) fact584 fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic11 (SecondCountableTopology Circle) (TopologyByExample.WeightAtMostContinuum Circle) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Circle))) fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1043 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1042 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic17 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) h1043 fact588
    exact h1042
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1046 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1045 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) h1046 fact588
    exact h1045
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1047 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1044 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic11 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) h1047 fact590
    exact h1044
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube :=
  propLogic52 (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum) (CompactSpace TopologyByExample.LexicographicHilbertCube) (T2Space TopologyByExample.LexicographicHilbertCube) (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h3 := h3)) fact589 fact591 fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact587 fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 (CompactSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube))) fact589 fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic39 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : FirstCountableTopology (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact579 fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : FrechetUrysohnSpace Circle :=
  propLogic11 (FirstCountableTopology Circle) (FrechetUrysohnSpace Circle) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle))) fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube))) fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : FrechetUrysohnSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact600 fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : SequentialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (SequentialSpace Circle) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle))) fact600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube) (SequentialSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube))) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : SequentialSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact603 fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Circle) (SecondCountableTopology Circle) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle))) fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic17 (TopologyByExample.CountablyTightSpace Circle) (TopologyByExample.HereditarilySeparableSpace Circle) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube) (SequentialSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube))) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact607 fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : TopologyByExample.RadialSpace Circle :=
  propLogic11 (FrechetUrysohnSpace Circle) (TopologyByExample.RadialSpace Circle) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle))) fact600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube))) fact601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : TopologyByExample.RadialSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact610 fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : SeqCompactSpace Circle :=
  propLogic30 (CountablyCompactSpace Circle) (SequentialSpace Circle) (SeqCompactSpace Circle) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle))) fact603 fact584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicHilbertCube) (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1092 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1089 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) h1092 fact590 fact614
    exact h1089
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : SeqCompactSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact613 fact615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : TopologyByExample.DyadicSpace Circle :=
  propLogic16 (CompactSpace Circle) (TopologyByExample.DyadicSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle))) fact576 fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic73 (TopologyByExample.DyadicSpace Circle) (Finite Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2)) fact617 fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic33 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : PerfectlyNormalSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : CompletelyNormalSpace Circle :=
  propLogic17 (CompletelyNormalSpace Circle) (PerfectlyNormalSpace Circle) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle))) fact620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic34 (CompletelyNormalSpace Circle) (TopologyByExample.ContainsBetaNat Circle) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle))) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogic34 (Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube))) fact582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic19 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact622 fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic11 (CompactSpace TopologyByExample.LexicographicHilbertCube) (SigmaCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic17 (LindelofSpace TopologyByExample.LexicographicHilbertCube) (SigmaCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube))) fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube))) fact572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic31 (HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) (LindelofSpace TopologyByExample.LexicographicHilbertCube) (PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube))) fact626 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace Circle) (TopologicalSpace.MetrizableSpace Circle) (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1124 : (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicHilbertCube := h1
      let : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1123 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogic87 (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) h1124 fact589 fact590 fact598
    exact h1123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact630 fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1128 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1127 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic17 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) h1128 fact590
    exact h1127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : CompletelyNormalSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact621 fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube))) fact573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : ¬(DiscreteTopology Circle) :=
  propLogic12 (CompactSpace Circle) (DiscreteTopology Circle) (Finite Circle) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle))) fact576 fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic31 (DiscreteTopology Circle) (TopologyByExample.LocallyArcConnectedSpace Circle) (TopologyByExample.ScatteredSpace Circle) (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle))) fact637 fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic3 _ _ _ («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic77 (CompactSpace Circle) (∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) (TopologicalSpace.MetrizableSpace Circle) (T2Space Circle) (ZeroDimensionalSpace Circle) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle))) fact576 fact578 fact577 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic3 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic11 (TopologyByExample.ArcConnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle))) fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : PreconnectedSpace Circle :=
  propLogic17 (PreconnectedSpace Circle) (TopologyByExample.PathPreconnectedSpace Circle) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle))) fact645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ¬(Subsingleton Circle) :=
  propLogic2 (Finite Circle) (Subsingleton Circle) (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Circle))) fact570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(PreirreducibleSpace Circle) :=
  propLogic35 (PreirreducibleSpace Circle) (Subsingleton Circle) (T2Space Circle) (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Circle))) fact578 fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(ExtremallyDisconnected Circle) :=
  propLogic12 (PreconnectedSpace Circle) (ExtremallyDisconnected Circle) (PreirreducibleSpace Circle) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (Circle))) fact646 fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic3 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : RegularSpace Circle :=
  propLogic11 (TopologicalSpace.MetrizableSpace Circle) (RegularSpace Circle) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : WeaklyLocallyCompactSpace Circle :=
  propLogic11 (CompactSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle))) fact576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : CompletelyRegularSpace Circle :=
  propLogic15 (CompletelyRegularSpace Circle) (RegularSpace Circle) (WeaklyLocallyCompactSpace Circle) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle))) fact651 fact652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic78 (CompletelyRegularSpace Circle) (TopologyByExample.FSpace Circle) (TopologyByExample.HasNontrivialConvergentSequence Circle) (T2Space Circle) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle))) fact653 fact578 fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic3 _ _ _ («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact576 fact589 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := by
  have h1173 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) → (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicHilbertCube
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube := h1
    let : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
  have h1172 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := propLogic131 (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) h1173 fact658 fact590 fact573
  exact h1172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube))) fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic39 _ _ _ («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : ¬(PreconnectedSpace (sp8)) :=
  have _h1179 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h1180 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : CompactSpace (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact576 fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : T2Space (sp8) :=
  propLogic29 _ _ _ («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube))) fact578 fact591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic2 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (SecondCountableTopology TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan))) fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan))) fact667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : ¬(SecondCountableTopology (sp6)) :=
  have _h1192 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : ¬(Finite (sp6)) :=
  propLogic0 (Finite (sp6)) (SecondCountableTopology (sp6)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6))) fact669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(Countable (sp6)) :=
  have _h1196 : Nonempty (ℕ → Bool) := inferInstance
  have _h1197 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic119 _ _ _ («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1)) fact672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan))) fact674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic113 (Cardinal.mk (sp6) ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum) (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2)) fact673 fact675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool))) fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic11 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool))) fact677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic80 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan))) fact679 fact680 fact681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic113 (TopologyByExample.WeightAtMostContinuum (sp6)) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact678 fact682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h1218 : Nonempty (ℕ → Bool) := inferInstance
  have _h1219 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic112 _ _ _ («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : TopologicalSpace.SeparableSpace Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologicalSpace.SeparableSpace Bool) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool))) fact228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-separable» (X := (Bool))) fact688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan))) fact690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic113 (TopologicalSpace.SeparableSpace (sp6)) (TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact689 fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp6))) fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic17 (T1Space TopologyByExample.FranklinRajagopalan) (T2Space TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic17 (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan))) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic71 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (LindelofSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan))) fact696 fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic72 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan))) fact694 fact698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : ¬(FirstCountableTopology (sp6)) :=
  have _h1240 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  have _h1244 : Nonempty (ℕ → Bool) := inferInstance
  have _h1245 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic115 _ _ _ («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic0 (FrechetUrysohnSpace (sp6)) (TopologyByExample.RadialSpace (sp6)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6))) fact702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (SequentialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan))) fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : ¬(SequentialSpace (sp6)) :=
  have _h1251 : Nonempty (ℕ → Bool) := inferInstance
  have _h1252 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic115 _ _ _ («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h1255 : Nonempty (ℕ → Bool) := inferInstance
  have _h1256 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic115 _ _ _ («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic17 (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan))) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : SeqCompactSpace (sp6) :=
  propLogic113 (SeqCompactSpace (sp6)) (SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact245 fact708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h1263 : Nonempty (ℕ → Bool) := inferInstance
  have _h1264 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic124 _ _ _ («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic69 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan))) fact680 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : T2Space (sp6) :=
  propLogic113 (T2Space (sp6)) (T2Space TopologyByExample.CompactFranklinRajagopalan) (T2Space (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact267 fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic59 (TopologyByExample.ContainsBetaNat (sp6)) (SeqCompactSpace (sp6)) (T2Space (sp6)) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6))) fact712 fact709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h1273 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic71 (CompactSpace TopologyByExample.FranklinRajagopalan) (CountablyCompactSpace TopologyByExample.FranklinRajagopalan) (ParacompactSpace TopologyByExample.FranklinRajagopalan) (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan))) fact696 fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan))) fact715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h1280 : Nonempty (ℕ → Bool) := inferInstance
  have _h1281 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic115 _ _ _ («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool))) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : T1Space (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-t1» (X := (Bool))) fact718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic125 _ _ («conditional_rule.countable-power-discrete» (X := (Bool))) fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact721 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic118 _ _ _ _ _ _ _ _ _ («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact685 fact719 fact230 fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact722 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan))) fact704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact723 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h1294 : Nonempty (ℕ → Bool) := inferInstance
  have _h1295 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic115 _ _ _ («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact724 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h1298 : Nonempty (ℕ → Bool) := inferInstance
  have _h1299 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic119 _ _ _ («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact725 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact726 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (TotallySeparatedSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan))) fact725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact727 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic66 (T2Space TopologyByExample.FranklinRajagopalan) (TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan) (WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan) (ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan))) fact680 fact726 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact728 : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic84 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan))) fact727 fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact729 : ZeroDimensionalSpace (sp6) :=
  propLogic113 (ZeroDimensionalSpace (sp6)) (ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact264 fact728
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact730 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h1310 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic1 _ _ («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact731 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h1313 : Nonempty (ℕ → Bool) := inferInstance
  have _h1314 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic127 _ _ _ («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact732 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic46 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact733 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h1320 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h1319 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic0 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) h1320 fact701
  exact h1319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact734 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  have _h1321 : Nonempty (ℕ → Bool) := inferInstance
  have _h1322 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic166 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact732 fact733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact735 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact736 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan))) fact735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact737 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic0 (Countable TopologyByExample.FranklinRajagopalan) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan))) fact666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact738 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic70 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan))) fact737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact739 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic21 (Countable TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan))) fact736 fact738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact740 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h1333 : Nonempty (ℕ → Bool) := inferInstance
  have _h1334 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic112 _ _ _ («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact741 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan))) fact690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact742 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan))) fact741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact743 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) (TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2)) fact742 fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact744 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h1343 : Nonempty (ℕ → Bool) := inferInstance
  have _h1344 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic112 _ _ _ («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact745 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan))) fact701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact746 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) (FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan))) fact745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact747 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h1351 : Nonempty (ℕ → Bool) := inferInstance
  have _h1352 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic112 _ _ _ («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact748 : ¬(PreconnectedSpace Bool) :=
  propLogic81 (PreconnectedSpace Bool) (DiscreteTopology Bool) (Subsingleton Bool) (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool))) fact253 fact260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact749 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic42 _ _ («conditional_rule.countable-power-connected» (X := (Bool))) fact748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact750 : ¬(PreconnectedSpace (sp6)) :=
  have _h1359 : Nonempty (ℕ → Bool) := inferInstance
  have _h1360 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic119 _ _ _ («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact751 : CompactSpace (sp6) :=
  propLogic113 (CompactSpace (sp6)) (CompactSpace TopologyByExample.CompactFranklinRajagopalan) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan))) fact275 fact732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact752 : ¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact753 : ¬(SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) (SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact754 : ¬(Finite TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic0 (Finite TopologyByExample.HellyModDoubleArrow.Space) (SecondCountableTopology TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact755 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_hereditarilySeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact756 : ¬(Countable TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic0 (Countable TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact757 : Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum := TopologyByExample.HellyModDoubleArrow.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact758 : TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact759 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact760 : TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact761 : ∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact762 : FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.frechetUrysohnSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact763 : SequentialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact764 : TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space) (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact765 : TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact766 : CompactSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact767 : CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic11 (CompactSpace TopologyByExample.HellyModDoubleArrow.Space) (CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact768 : SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact763 fact767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact769 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic25 (Finite TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space) (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2)) fact768 fact754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact770 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact771 : ¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := TopologyByExample.HellyModDoubleArrow.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact772 : ¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact773 : T2Space TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact774 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space) (T2Space TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact773 fact771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact775 : T1Space TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic17 (T1Space TopologyByExample.HellyModDoubleArrow.Space) (T2Space TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact776 : PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space := TopologyByExample.HellyModDoubleArrow.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact777 : ¬(DiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact778 : ¬(TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) (DiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) (TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact776 fact777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact779 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic62 (TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space) (T1Space TopologyByExample.HellyModDoubleArrow.Space) (TotallyDisconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact775 fact778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact780 : ¬(IndiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) (PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact781 : ¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) (IndiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) (ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact776 fact780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact782 : WeaklyLocallyCompactSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic11 (CompactSpace TopologyByExample.HellyModDoubleArrow.Space) (WeaklyLocallyCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact783 : RegularSpace TopologyByExample.HellyModDoubleArrow.Space :=
  propLogic15 (RegularSpace TopologyByExample.HellyModDoubleArrow.Space) (T2Space TopologyByExample.HellyModDoubleArrow.Space) (WeaklyLocallyCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact773 fact782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact784 : ¬(PreirreducibleSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic35 (PreirreducibleSpace TopologyByExample.HellyModDoubleArrow.Space) (IndiscreteTopology TopologyByExample.HellyModDoubleArrow.Space) (RegularSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact783 fact780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact785 : ¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic12 (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) (ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space) (PreirreducibleSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact776 fact784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact786 : ¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic36 (CompactSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space) (Finite TopologyByExample.HellyModDoubleArrow.Space) (T2Space TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h4 := h4)) fact766 fact773 fact754 fact770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact787 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := by
  have h1415 : (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.HellyModDoubleArrow.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)
  have h1414 : ¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space) (∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder) h1415 fact771
  exact h1414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact788 : ¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic35 (TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.dyadic-radial-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact765 fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact789 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space)) (h2 := h2)) fact761 fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact790 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space) (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.HellyModDoubleArrow.Space))) fact760 fact759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact791 : ¬(Finite (sp7)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact792 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact793 : T1Space TopologyByExample.RationalSequence :=
  propLogic17 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence))) fact792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact794 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence))) fact793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact795 : T1Space (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact719 fact794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact796 : NormalSpace (ℕ → Bool) :=
  propLogic11 (CompletelyNormalSpace (ℕ → Bool)) (NormalSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool))) fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact797 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact798 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic98 _ _ _ _ («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence))) fact792 fact797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact799 : NormalSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact796 fact798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact800 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact801 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact802 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic83 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2)) fact800 fact801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact803 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (PerfectlyNormalSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence))) fact802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact804 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence))) fact803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact805 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact806 : ¬(Countable (sp7)) :=
  propLogic180 (Countable (sp7)) (NormalSpace (sp7)) (PerfectlyNormalSpace (sp7)) (T1Space (sp7)) (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp7))) fact795 fact799 fact805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact807 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact808 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1)) fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact809 : Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence))) fact808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact810 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic123 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact673 fact809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact811 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic15 (RegularSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence))) fact792 fact797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact812 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic30 (RegularSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence))) fact800 fact811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact813 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence))) fact797 fact792 fact812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact814 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact678 fact813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact815 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact816 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2 (FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence))) fact815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact817 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact816
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact818 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence))) fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact819 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact689 fact818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact820 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool))) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact821 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence))) fact800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact822 : ∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence))) fact821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact823 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic123 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact820 fact822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact824 : ¬(FirstCountableTopology (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact825 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact826 : FrechetUrysohnSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact231 fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact827 : SequentialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.RationalSequence))) fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact828 : SequentialSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact233 fact827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact829 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint TopologyByExample.RationalSequence))) fact827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact830 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact237 fact829
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact831 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence))) fact825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact832 : TopologyByExample.RadialSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact240 fact831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact833 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact834 : SeqCompactSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact245 fact833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact835 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact836 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic69 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence))) fact792 fact797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact837 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic59 (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) (T2Space (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence))) fact836 fact833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact838 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic128 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact250 fact837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact839 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (ParacompactSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence))) fact802
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact840 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence))) fact839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact841 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact840
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact842 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic83 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2)) fact800 fact801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact843 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence))) fact842
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact844 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact843
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact845 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact846 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact847 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic119 _ _ _ («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact848 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact849 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence))) fact848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact850 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic66 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence))) fact792 fact849 fact797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact851 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic84 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence))) fact850 fact797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact852 : ZeroDimensionalSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact264 fact851
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact853 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact854 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact855 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact856 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h1534 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h1533 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) h1534 fact843
  exact h1533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact857 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact275 fact855 fact856
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact858 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact859 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence))) fact858
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact860 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic13 (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1)) fact807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact861 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic2 (Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) (Countable TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence))) fact860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact862 : ¬(Countable (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic70 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence))) fact861
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact863 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic21 (Countable (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence)) (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (OnePoint TopologyByExample.RationalSequence))) fact859 fact862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact864 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact863
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact865 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic12 (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)) (h2 := h2)) fact822 fact816
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact866 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact865
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact867 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence))) fact818 fact816
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact868 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic112 _ _ _ («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact869 : TopologyByExample.ScatteredSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool))) fact253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact870 : T0Space Bool :=
  propLogic11 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool))) fact869
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact871 : TotallySeparatedSpace Bool :=
  propLogic89 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool))) fact263 fact870
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact872 : TotallyDisconnectedSpace Bool :=
  propLogic17 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool))) fact871
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact873 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-totally-disconnected» (X := (Bool))) fact872
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact874 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic65 (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) (T1Space (OnePoint TopologyByExample.RationalSequence)) (TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence))) fact859 fact794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact875 : TotallyDisconnectedSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact873 fact874
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact876 : ¬(DiscreteTopology (sp7)) :=
  propLogic119 _ _ _ («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact877 : ¬(PreconnectedSpace (sp7)) :=
  propLogic35 (PreconnectedSpace (sp7)) (DiscreteTopology (sp7)) (TotallyDisconnectedSpace (sp7)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7))) fact875 fact876
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact878 : CompactSpace (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact275 fact855
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact879 : T2Space (sp7) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (OnePoint TopologyByExample.RationalSequence))) fact267 fact836
-- 0000000011111100000000000001: wedge(compact-supercontinuum-star, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space))) := ⟨fact11, fact18, fact19, fact20, fact23, fact17, fact25, fact26, fact29, fact32, fact35, fact37, fact43, fact48, fact55, fact57, fact60, fact61, fact63, fact69, fact70, fact75, fact77, fact78, fact79, fact85, fact87, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)) = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  Core.mk_realises 134233856 (dec_false fact11) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact23) (dec_false fact17) (dec_false fact25) (dec_false fact26) (dec_true fact29) (dec_true fact32) (dec_true fact35) (dec_true fact37) (dec_true fact43) (dec_true fact48) (dec_false fact55) (dec_false fact57) (dec_false fact60) (dec_false fact61) (dec_false fact63) (dec_false fact69) (dec_false fact70) (dec_false fact75) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact85) (dec_false fact87) (dec_true fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.Helly.Space)), inferInstance, ⟨fact92, fact71⟩, realises31⟩
-- 0000000011111100110000000000: sum(fort-two-to-c, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact96, fact106, fact107, fact108, fact111, fact105, fact115, fact116, fact119, fact122, fact125, fact127, fact133, fact135, fact142, fact145, fact147, fact149, fact151, fact160, fact161, fact164, fact169, fact171, fact173, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212736 : Nat).testBit i.val) :=
  Core.mk_realises 212736 (dec_false fact96) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact105) (dec_false fact115) (dec_false fact116) (dec_true fact119) (dec_true fact122) (dec_true fact125) (dec_true fact127) (dec_true fact133) (dec_true fact135) (dec_false fact142) (dec_false fact145) (dec_true fact147) (dec_true fact149) (dec_false fact151) (dec_false fact160) (dec_false fact161) (dec_false fact164) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact178) (dec_false fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact181, fact182⟩, realises41⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact186, fact188, fact189, fact190, fact191, fact187, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact209, fact210, fact211, fact212, fact213, fact214, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact187) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact216, fact207⟩, realises42⟩
-- 0000000011111100110010000110: sum(cantor-set, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact219, fact221, fact222, fact223, fact224, fact220, fact225, fact226, fact232, fact234, fact238, fact241, fact246, fact248, fact251, fact252, fact257, fact258, fact259, fact262, fact265, fact270, fact274, fact276, fact277, fact280, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  Core.mk_realises 101924608 (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact220) (dec_false fact225) (dec_false fact226) (dec_true fact232) (dec_true fact234) (dec_true fact238) (dec_true fact241) (dec_true fact246) (dec_true fact248) (dec_false fact251) (dec_false fact252) (dec_true fact257) (dec_true fact258) (dec_false fact259) (dec_false fact262) (dec_true fact265) (dec_false fact270) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_true fact280) (dec_true fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (101924608 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, ⟨fact285, fact286⟩, realises48⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact289, fact293, fact291, fact287, fact296, fact302, fact303, fact304, fact305, fact307, fact306, fact308, fact309, fact310, fact290, fact295, fact311, fact294, fact312, fact313, fact316, fact319, fact322, fact323, fact297, fact324, fact325, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact289) (dec_false fact293) (dec_false fact291) (dec_false fact287) (dec_false fact296) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact307) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact290) (dec_false fact295) (dec_false fact311) (dec_false fact294) (dec_false fact312) (dec_false fact313) (dec_false fact316) (dec_false fact319) (dec_false fact322) (dec_false fact323) (dec_true fact297) (dec_false fact324) (dec_false fact325) (dec_true fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact299, fact298⟩, realises55⟩
-- 0001000000011100010000000000: sum(lexicographic-cube-kappa, arcless-hereditarily-decomposable-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)))) := ⟨fact332, fact339, fact340, fact344, fact348, fact338, fact350, fact351, fact354, fact355, fact357, fact361, fact368, fact372, fact378, fact380, fact382, fact383, fact385, fact389, fact392, fact395, fact402, fact403, fact405, fact408, fact409, fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)) = (fun i ↦ (145416 : Nat).testBit i.val) :=
  Core.mk_realises 145416 (dec_false fact332) (dec_false fact339) (dec_false fact340) (dec_true fact344) (dec_false fact348) (dec_false fact338) (dec_false fact350) (dec_false fact351) (dec_false fact354) (dec_false fact355) (dec_false fact357) (dec_true fact361) (dec_true fact368) (dec_true fact372) (dec_false fact378) (dec_false fact380) (dec_false fact382) (dec_true fact383) (dec_false fact385) (dec_false fact389) (dec_false fact392) (dec_false fact395) (dec_false fact402) (dec_false fact403) (dec_false fact405) (dec_false fact408) (dec_false fact409) (dec_false fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.SineInsertionConstruction.Space)), inferInstance, ⟨fact411, fact412⟩, realises73⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact416, fact421, fact424, fact433, fact435, fact420, fact437, fact440, fact441, fact443, fact452, fact456, fact461, fact463, fact466, fact469, fact471, fact472, fact474, fact477, fact483, fact486, fact487, fact489, fact490, fact494, fact496, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact416) (dec_false fact421) (dec_true fact424) (dec_true fact433) (dec_false fact435) (dec_false fact420) (dec_false fact437) (dec_false fact440) (dec_false fact441) (dec_false fact443) (dec_false fact452) (dec_false fact456) (dec_true fact461) (dec_true fact463) (dec_false fact466) (dec_false fact469) (dec_false fact471) (dec_false fact472) (dec_false fact474) (dec_true fact477) (dec_true fact483) (dec_false fact486) (dec_false fact487) (dec_false fact489) (dec_false fact490) (dec_false fact494) (dec_false fact496) (dec_false fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact498, fact499⟩, realises95⟩
-- 0011000011111100110000000001: wedge(compact-uncountable-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare))) := ⟨fact506, fact510, fact512, fact516, fact519, fact509, fact520, fact521, fact524, fact526, fact528, fact530, fact533, fact537, fact540, fact541, fact542, fact543, fact545, fact548, fact552, fact560, fact563, fact564, fact565, fact566, fact567, fact568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  Core.mk_realises 134430476 (dec_false fact506) (dec_false fact510) (dec_true fact512) (dec_true fact516) (dec_false fact519) (dec_false fact509) (dec_false fact520) (dec_false fact521) (dec_true fact524) (dec_true fact526) (dec_true fact528) (dec_true fact530) (dec_true fact533) (dec_true fact537) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_true fact543) (dec_false fact545) (dec_false fact548) (dec_false fact552) (dec_false fact560) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430476 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact569, fact553⟩, realises124⟩
-- 0011000111111100110000000000: sum(circle, lexicographic-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(Finite ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), @OrderTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) := ⟨fact571, fact575, fact583, fact593, fact596, fact574, fact597, fact599, fact602, fact605, fact609, fact612, fact616, fact619, fact624, fact629, fact632, fact634, fact636, fact640, fact643, fact650, fact655, fact656, fact657, fact661, fact662, fact663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) = (fun i ↦ (212876 : Nat).testBit i.val) :=
  Core.mk_realises 212876 (dec_false fact571) (dec_false fact575) (dec_true fact583) (dec_true fact593) (dec_false fact596) (dec_false fact574) (dec_false fact597) (dec_true fact599) (dec_true fact602) (dec_true fact605) (dec_true fact609) (dec_true fact612) (dec_true fact616) (dec_true fact619) (dec_false fact624) (dec_false fact629) (dec_true fact632) (dec_true fact634) (dec_false fact636) (dec_false fact640) (dec_false fact643) (dec_false fact650) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact661) (dec_false fact662) (dec_false fact663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212876 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), inferInstance, ⟨fact664, fact665⟩, realises141⟩
-- 0011011000001100000010000000: product(cantor-set, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact670, fact671, fact676, fact683, fact687, fact692, fact693, fact700, fact703, fact706, fact707, fact702, fact709, fact710, fact713, fact714, fact717, fact721, fact723, fact724, fact729, fact730, fact731, fact734, fact740, fact744, fact747, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  Core.mk_realises 1060972 (dec_false fact670) (dec_false fact671) (dec_true fact676) (dec_true fact683) (dec_false fact687) (dec_true fact692) (dec_true fact693) (dec_false fact700) (dec_false fact703) (dec_false fact706) (dec_false fact707) (dec_false fact702) (dec_true fact709) (dec_true fact710) (dec_false fact713) (dec_false fact714) (dec_false fact717) (dec_false fact721) (dec_false fact723) (dec_false fact724) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact734) (dec_false fact740) (dec_false fact744) (dec_false fact747) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact751, fact712⟩, realises154⟩
-- 0011011011111100000000000001: helly-mod-double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(Finite TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(Countable TopologyByExample.HellyModDoubleArrow.Space)) ∧ (Cardinal.mk TopologyByExample.HellyModDoubleArrow.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (∀ S : Set (Set TopologyByExample.HellyModDoubleArrow.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.HellyModDoubleArrow.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SequentialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (SeqCompactSpace TopologyByExample.HellyModDoubleArrow.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.HellyModDoubleArrow.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.HellyModDoubleArrow.Space, @OrderTopology TopologyByExample.HellyModDoubleArrow.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.HellyModDoubleArrow.Space)) ∧ (PreconnectedSpace TopologyByExample.HellyModDoubleArrow.Space) := ⟨fact754, fact756, fact757, fact758, fact759, fact760, fact761, fact752, fact762, fact763, fact764, fact765, fact768, fact769, fact770, fact772, fact774, fact771, fact755, fact779, fact781, fact785, fact786, fact787, fact788, fact789, fact790, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (TopologyByExample.HellyModDoubleArrow.Space) = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  Core.mk_realises 134233964 (dec_false fact754) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_false fact752) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact768) (dec_true fact769) (dec_false fact770) (dec_false fact772) (dec_false fact774) (dec_false fact771) (dec_false fact755) (dec_false fact779) (dec_false fact781) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233964 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HellyModDoubleArrow.Space), inferInstance, ⟨fact766, fact773⟩, realises161⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact791, fact806, fact810, fact814, fact817, fact819, fact823, fact824, fact826, fact828, fact830, fact832, fact834, fact835, fact838, fact805, fact841, fact844, fact846, fact847, fact852, fact853, fact854, fact857, fact864, fact866, fact868, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact791) (dec_false fact806) (dec_true fact810) (dec_true fact814) (dec_false fact817) (dec_true fact819) (dec_true fact823) (dec_false fact824) (dec_true fact826) (dec_true fact828) (dec_true fact830) (dec_true fact832) (dec_true fact834) (dec_true fact835) (dec_false fact838) (dec_false fact805) (dec_false fact841) (dec_false fact844) (dec_false fact846) (dec_false fact847) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact857) (dec_false fact864) (dec_false fact866) (dec_false fact868) (dec_false fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact878, fact879⟩, realises162⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
