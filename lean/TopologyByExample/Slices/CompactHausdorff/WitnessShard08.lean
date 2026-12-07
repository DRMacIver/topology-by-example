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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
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
import TopologyByExample.Theorems.RealCardinalities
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
Generated witness proof shard 08 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp2 := (TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp3 := (TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp4 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private noncomputable abbrev sp7 := OnePoint TopologyByExample.RationalSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact0 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact1 : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogic2 (Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) (Countable TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder))) fact0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2 : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogic2 (Countable TopologyByExample.StoneCechRemainder) (Finite TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder))) fact1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3 : ¬(Finite (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7 : ¬(Countable (sp2)) :=
  propLogic0 (Countable (sp2)) (TopologicalSpace.SeparableSpace (sp2)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2))) fact6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact9 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic49 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) (Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2)) fact0 fact8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic39 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact13 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) (PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact17 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact18 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic6 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechRemainder) (FirstCountableTopology TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechRemainder))) fact18 fact19 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : ¬(FirstCountableTopology (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact22 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 (CompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder))) fact18 fact19 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.StoneCechRemainder))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechRemainder) (CountablyCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder))) fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechRemainder) (SequentialSpace TopologyByExample.StoneCechRemainder) (SeqCompactSpace TopologyByExample.StoneCechRemainder) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder))) fact26 fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact28 : ¬(SequentialSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact29 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact30 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogic7 (CompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) (Finite TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4)) fact29 fact18 fact19 fact2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechRemainder))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact32 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact33 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34 : ¬(SeqCompactSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact35 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder))) fact35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact37 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact39 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic16 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space))) fact37 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space))) fact39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact41 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp2)) :=
  propLogic19 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact36 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic33 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) (T2Space TopologyByExample.StoneCechRemainder) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder))) fact19 fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechRemainder))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact50 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic65 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space))) fact37 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space) (TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space))) fact52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact54 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space))) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic66 (T2Space TopologyByExample.StoneCechUncountable.Space) (TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space) (WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space) (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space))) fact38 fact53 fact55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ZeroDimensionalSpace (sp2) :=
  propLogic29 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact51 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space))) fact37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : TopologyByExample.FSpace (sp2) :=
  propLogic29 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact29 fact60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h95 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h94 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) h95 fact13
  exact h94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact18 fact54 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic21 (Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder))) fact66 fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder))) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic3 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(PreconnectedSpace (sp2)) :=
  have _h110 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  have _h111 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : CompactSpace (sp2) :=
  propLogic29 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact18 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : T2Space (sp2) :=
  propLogic29 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact19 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 (Countable (ℕ → Bool)) (Finite (ℕ → Bool)) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool))) fact74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(Finite (sp5)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space))) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(Countable (sp5)) :=
  propLogic0 (Countable (sp5)) (TopologicalSpace.SeparableSpace (sp5)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5))) fact79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3)) fact54 fact38 fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space))) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space))) fact54 fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space))) fact54 fact38 fact81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(FirstCountableTopology (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space))) fact85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic26 (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space))) fact39 fact90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space))) fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space))) fact11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (Finite TopologyByExample.StoneCechUncountable.Space) (SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space))) fact94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic164 (Finite TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2)) fact95 fact40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (SequentialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space))) fact93 fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(SequentialSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic7 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) (Finite TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4)) fact60 fact54 fact38 fact95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic9 (CompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space))) fact54 fact38 fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(SeqCompactSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : Finite Bool :=
  have h181 : Finite Bool := inferInstance
  let : Finite Bool := h181
  (by
    let X := Bool
    let h_finite := h181
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : CompactSpace Bool :=
  propLogic17 (CompactSpace Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : Countable Bool :=
  propLogic17 (Countable Bool) (Finite Bool) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : SeqCompactSpace Bool :=
  propLogic65 (CompactSpace Bool) (Countable Bool) (SeqCompactSpace Bool) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool))) fact106 fact107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : SeqCompactSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-sequentially-compact» (X := (Bool))) fact108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic25 (Finite (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2)) fact109 fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic116 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) (PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space))) fact93 fact88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space))) fact99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) (T2Space TopologyByExample.StoneCechUncountable.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space))) fact38 fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) (TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space))) fact78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(Subsingleton Bool) :=
  have h210 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h210
  (by
    let X := Bool
    let h_nontrivial := h210
    exact (not_subsingleton X))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic125 _ _ («conditional_rule.countable-power-scattered» (X := (Bool))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic119 _ _ _ («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ZeroDimensionalSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-zero-dimensional» (X := (Bool))) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ZeroDimensionalSpace (sp5) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact126 fact56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : T2Space Bool :=
  propLogic11 (TopologicalSpace.MetrizableSpace Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool))) fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : T2Space (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-t2» (X := (Bool))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic71 (Finite (ℕ → Bool)) (SeqCompactSpace (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool))) fact109 fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic35 (ExtremallyDisconnected (ℕ → Bool)) (TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool))) fact130 fact131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : CompletelyRegularSpace Bool :=
  propLogic17 (CompletelyRegularSpace Bool) (ZeroDimensionalSpace Bool) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool))) fact125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-completely-regular» (X := (Bool))) fact134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic78 (CompletelyRegularSpace (ℕ → Bool)) (TopologyByExample.FSpace (ℕ → Bool)) (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) (T2Space (ℕ → Bool)) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool))) fact135 fact130 fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : CompactSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-compact» (X := (Bool))) fact106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h244 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h243 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic12 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) h244 fact93 fact96
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact138 fact54 fact139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space))) fact91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic112 _ _ _ («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(PreconnectedSpace (sp5)) :=
  have _h257 : Nonempty (ℕ → Bool) := inferInstance
  have _h258 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : CompactSpace (sp5) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact138 fact54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : T2Space (sp5) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space))) fact130 fact38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 (Finite TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow))) fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(Finite (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic4 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3)) fact157 fact154 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic27 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space))) fact154 fact156 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h285 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(Countable (sp3)) :=
  propLogic0 (Countable (sp3)) (TopologicalSpace.SeparableSpace (sp3)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3))) fact162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h291 : Nonempty (ℕ → Bool) := inferInstance
  have _h292 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic112 _ _ _ («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h297 : Nonempty (ℕ → Bool) := inferInstance
  have _h298 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic112 _ _ _ («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic35 (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (SecondCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow))) fact168 fact149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic87 (CompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact157 fact154 fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic104 (CompactSpace TopologyByExample.FortTwoToC.Space) (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4)) fact157 fact154 fact172 fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h311 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FortTwoToC.Space))) fact157 fact154 fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h318 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : ¬(FirstCountableTopology (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FirstCountableTopology TopologyByExample.DoubleArrow) (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow))) fact179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic16 (CompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (TopologicalSpace.MetrizableSpace Bool) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool))) fact106 fact128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.EberleinCompactSpace Bool) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool))) fact181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace Bool) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool))) fact182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic113 (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact183 fact153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic11 (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : FrechetUrysohnSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact180 fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : SecondCountableTopology Bool :=
  propLogic11 (Finite Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool))) fact105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : FirstCountableTopology Bool :=
  propLogic17 (FirstCountableTopology Bool) (SecondCountableTopology Bool) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : FirstCountableTopology (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-first-countable» (X := (Bool))) fact189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space))) fact155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic154 _ _ _ _ _ _ _ _ _ («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact138 fact130 fact190 fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : SequentialSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact187 fact192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h353 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h352 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic11 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) h353 fact194
    exact h352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h354 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h351 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic15 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) h354 fact195 fact168
    exact h351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow))) fact196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : SecondCountableTopology (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-second-countable» (X := (Bool))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (SecondCountableTopology (ℕ → Bool)) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool))) fact198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (ℕ → Bool)) (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool))) fact199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (SequentialSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space))) fact191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic155 _ _ _ _ _ _ _ («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact138 fact130 fact200 fact201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact197 fact202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.DoubleArrow) (TopologyByExample.RadialSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow))) fact180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic11 (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : TopologyByExample.RadialSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact204 fact205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h377 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h376 : CompactSpace TopologyByExample.DoubleArrow := propLogic17 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) h377 fact194
    exact h376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (CountablyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h379 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h374 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic30 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) h379 fact195 fact208
    exact h374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic113 (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (SeqCompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact109 fact172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : SeqCompactSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact209 fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : T2Space TopologyByExample.DoubleArrow :=
  propLogic17 (T2Space TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : T1Space TopologyByExample.DoubleArrow :=
  propLogic17 (T1Space TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow))) fact213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 (DiscreteTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow))) fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic31 (DiscreteTopology TopologyByExample.DoubleArrow) (SequentialSpace TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow))) fact187 fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) (T1Space TopologyByExample.DoubleArrow) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2)) fact214 fact216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1)) fact219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic34 (Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow))) fact220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic113 (T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (T2Space TopologyByExample.FortTwoToC.Space) (T2Space (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact130 fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic59 (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact222 fact210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic128 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact221 fact223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (CompactSpace TopologyByExample.FortTwoToC.Space) (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space))) fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic5 (CountablyCompactSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space))) fact225 fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h411 : Nonempty (ℕ → Bool) := inferInstance
  propLogic1 _ _ («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : T1Space Bool :=
  propLogic17 (T1Space Bool) (T2Space Bool) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool))) fact129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : T1Space (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-t1» (X := (Bool))) fact229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic125 _ _ («conditional_rule.countable-power-discrete» (X := (Bool))) fact121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic118 _ _ _ _ _ _ _ _ _ («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact226 fact230 fact190 fact231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic21 (CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact222 fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) (TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h432 : Nonempty (ℕ → Bool) := inferInstance
  have _h433 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic115 _ _ _ («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic31 (Countable TopologyByExample.DoubleArrow) (HereditarilyLindelofSpace TopologyByExample.DoubleArrow) (TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow))) fact239 fact240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (TotallySeparatedSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow))) fact212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic11 (CompactSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow))) fact207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic66 (T2Space TopologyByExample.DoubleArrow) (TotallyDisconnectedSpace TopologyByExample.DoubleArrow) (WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow) (ZeroDimensionalSpace TopologyByExample.DoubleArrow) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow))) fact213 fact243 fact244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (ParacompactSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space))) fact246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic110 (ParacompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space))) fact247 fact154 fact171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic113 (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact126 fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ZeroDimensionalSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact245 fact249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic36 (CompactSpace TopologyByExample.DoubleArrow) (TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (Finite TopologyByExample.DoubleArrow) (T2Space TopologyByExample.DoubleArrow) (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4)) fact207 fact213 fact150 fact221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.DoubleArrow) (TopologyByExample.FSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic113 (CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (CompactSpace TopologyByExample.FortTwoToC.Space) (CompactSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact138 fact157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h467 : (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) → (FirstCountableTopology TopologyByExample.FortTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.FortTwoToC.Space)
  have h466 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic37 (TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space) (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) h467 fact201 fact176
  exact h466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h468 : Nonempty (ℕ → Bool) := inferInstance
  have _h469 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic166 _ _ _ _ _ («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact157 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact207 fact255 fact257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic62 (TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow))) fact179 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow))) fact168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2)) fact261 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) (TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow))) fact168 fact169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : TopologyByExample.ScatteredSpace Bool :=
  propLogic11 (DiscreteTopology Bool) (TopologyByExample.ScatteredSpace Bool) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool))) fact124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : T0Space Bool :=
  propLogic11 (TopologyByExample.ScatteredSpace Bool) (T0Space Bool) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool))) fact266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TotallySeparatedSpace Bool :=
  propLogic89 (T0Space Bool) (TotallySeparatedSpace Bool) (ZeroDimensionalSpace Bool) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool))) fact125 fact267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : TotallyDisconnectedSpace Bool :=
  propLogic17 (TotallyDisconnectedSpace Bool) (TotallySeparatedSpace Bool) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Bool))) fact268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic43 _ _ («conditional_rule.countable-power-totally-disconnected» (X := (Bool))) fact269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic17 (T1Space TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space))) fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic65 (TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space) (T1Space TopologyByExample.FortTwoToC.Space) (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space))) fact171 fact271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic113 (TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) (TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space) (TotallyDisconnectedSpace (ℕ → Bool)) (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space))) fact270 fact272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : TotallyDisconnectedSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact243 fact273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(DiscreteTopology (sp3)) :=
  propLogic119 _ _ _ («conditional_rule.sum-discrete» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(PreconnectedSpace (sp3)) :=
  propLogic35 (PreconnectedSpace (sp3)) (DiscreteTopology (sp3)) (TotallyDisconnectedSpace (sp3)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp3))) fact274 fact275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : CompactSpace (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact207 fact255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : T2Space (sp3) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) fact213 fact222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 (Finite TopologyByExample.FortTwoToC.Space) (SecondCountableTopology TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space))) fact279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(Finite (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(Countable (sp1)) :=
  propLogic0 (Countable (sp1)) (TopologicalSpace.SeparableSpace (sp1)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1))) fact282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic3 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (FirstCountableTopology TopologyByExample.FortTwoToC.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(FirstCountableTopology (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : FrechetUrysohnSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact155 fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : SequentialSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact191 fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact201 fact295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : TopologyByExample.RadialSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact156 fact297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic17 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact293 fact300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : SeqCompactSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact172 fact301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic25 (Finite TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2)) fact172 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic33 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space))) fact246 fact154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space))) fact305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic19 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact306 fact308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact246 fact311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (T2Space TopologyByExample.TodorcevicCorsonCompact.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact311 fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : CompletelyNormalSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact305 fact314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic39 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ZeroDimensionalSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact248 fact319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic71 (Finite TopologyByExample.FortTwoToC.Space) (SeqCompactSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space))) fact172 fact280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space))) fact154 fact321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space))) fact248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic78 (CompletelyRegularSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space) (T2Space TopologyByExample.FortTwoToC.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space))) fact324 fact154 fact303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact157 fact299 fact256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space))) fact173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic3 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic39 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact153 fact290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(PreconnectedSpace (sp1)) :=
  have _h609 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h610 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : CompactSpace (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact157 fact299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : T2Space (sp1) :=
  propLogic29 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space))) fact154 fact313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic17 (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.finite-t1-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact337 fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact346 fact347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact346 fact336 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact343 fact336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact346 fact336 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic11 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact353 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact336 fact357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic101 (CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact346 fact336 fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic5 (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) (ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact362 fact363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic0 (ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h661 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h660 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) h661 fact357
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact345 fact344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space))) fact367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(Finite (sp6)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : ¬(Countable (sp6)) :=
  propLogic0 (Countable (sp6)) (TopologicalSpace.SeparableSpace (sp6)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6))) fact370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic11 (SecondCountableTopology Bool) (TopologyByExample.WeightAtMostContinuum Bool) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool))) fact188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic11 (TopologyByExample.WeightAtMostContinuum Bool) (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool))) fact373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic123 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact374 fact66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(FirstCountableTopology (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact24
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(SequentialSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : ¬(SeqCompactSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic116 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic119 _ _ _ («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ZeroDimensionalSpace (sp6) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact126 fact51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic126 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact138 fact18 fact62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic112 _ _ _ («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(PreconnectedSpace (sp6)) :=
  have _h725 : Nonempty (ℕ → Bool) := inferInstance
  have _h726 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : CompactSpace (sp6) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact138 fact18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : T2Space (sp6) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder))) fact130 fact19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic160 (Finite TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic8 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) (SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact404 fact405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic61 (CompactSpace TopologyByExample.CantorCubeContinuum.Space) (Countable TopologyByExample.CantorCubeContinuum.Space) (SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact403 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact408 : ¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) :=
  propLogic20 (Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact410 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic20 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact411 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) (PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact413 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact414 : ∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact415 : ¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic6 (Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeContinuum.Space) (FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact403 fact405 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact416 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic165 (Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.CantorCubeContinuum.Space) (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space)) (h4 := h4)) fact403 fact405 fact414 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact417 : CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic11 (CompactSpace TopologyByExample.CantorCubeContinuum.Space) (CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact418 : ¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic12 (CountablyCompactSpace TopologyByExample.CantorCubeContinuum.Space) (SequentialSpace TopologyByExample.CantorCubeContinuum.Space) (SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact417 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact419 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic13 (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact420 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 (CompactSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space) (SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact403 fact405 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact421 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact405 fact410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact422 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 (TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact423 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic101 (CompactSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space) (SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact403 fact405 fact406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact424 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact425 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic34 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact426 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact405 fact425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact427 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space) (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic78 (CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) (T2Space TopologyByExample.CantorCubeContinuum.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact427 fact405 fact401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact429 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := by
  have h775 : (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeContinuum.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)
  have h774 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder) h775 fact410
  exact h774
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact430 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.dyadicSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact431 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic21 (Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum) (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact409 fact408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact432 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CantorCubeContinuum.Space))) fact431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact433 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact434 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact435 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact436 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact437 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact438 : ¬(Finite (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact439 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact440 : ¬(Countable (sp0)) :=
  propLogic0 (Countable (sp0)) (TopologicalSpace.SeparableSpace (sp0)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0))) fact439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact441 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact443 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact444 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact446 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic67 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact443 fact444 fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact447 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact448 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic123 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact446 fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact449 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic52 (Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h3 := h3)) fact443 fact444 fact446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact450 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact451 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact452 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h810 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h809 : T2Space TopologyByExample.OmegaOne := propLogic11 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) h810 fact451
    exact h809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact453 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact454 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic69 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne))) fact452 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic52 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (CompactSpace (OnePoint TopologyByExample.OmegaOne)) (T2Space (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3)) fact450 fact454 fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact456 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact449 fact455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact457 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact458 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact443 fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact459 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact460 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic119 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact461 : T1Space TopologyByExample.OmegaOne :=
  propLogic17 (T1Space TopologyByExample.OmegaOne) (T2Space TopologyByExample.OmegaOne) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne))) fact452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact462 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact463 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic17 (CountablyCompactSpace TopologyByExample.OmegaOne) (∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s)) (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1)) fact462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact464 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact465 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic71 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (LindelofSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne))) fact463 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact466 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic72 _ _ _ («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne))) fact461 fact465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact467 : ¬(FirstCountableTopology (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact468 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact469 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (SequentialSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact470 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact471 : ¬(SequentialSpace (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-sequential» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact472 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact473 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h840 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h839 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic57 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) h840 fact472 fact466
  exact h839
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact474 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact475 : FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact476 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact477 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h848 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h847 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic11 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) h848 fact472
    exact h847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact478 : TopologyByExample.RadialSpace (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-radial» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact476 fact477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact479 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic86 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact476 fact443 fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact480 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact481 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic75 _ _ («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne))) fact480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact482 : SeqCompactSpace (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact479 fact481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact483 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic25 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2)) fact479 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact484 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic124 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact485 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact486 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic15 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact485 fact444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact487 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic34 (CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact488 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne))) fact447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact489 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic128 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact487 fact488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact491 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact492 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic2 (∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact493 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic31 (HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact491 fact492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact494 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact495 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic71 (CompactSpace TopologyByExample.OmegaOne) (CountablyCompactSpace TopologyByExample.OmegaOne) (ParacompactSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne))) fact463 fact464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact496 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne))) fact495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact497 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact498 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h887 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h886 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic17 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) h887 fact451
    exact h886
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact499 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic96 _ _ _ _ («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne))) fact498 fact452 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact500 : CompletelyNormalSpace (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact486 fact499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact501 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact502 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact503 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact504 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic88 (CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (Countable TopologyByExample.AlexandroffDuplicateCantor.Space) (FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact443 fact444 fact445 fact503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact505 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-scattered» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact506 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact507 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic65 (TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne) (T1Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne))) fact507 fact461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact509 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic66 (T2Space TopologyByExample.OmegaOne) (TotallyDisconnectedSpace TopologyByExample.OmegaOne) (WeaklyLocallyCompactSpace TopologyByExample.OmegaOne) (ZeroDimensionalSpace TopologyByExample.OmegaOne) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne))) fact452 fact508 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic84 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne))) fact509 fact453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact511 : ZeroDimensionalSpace (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact506 fact510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact512 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic71 (Finite TopologyByExample.AlexandroffDuplicateCantor.Space) (SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact479 fact437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact513 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact444 fact512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact514 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact515 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic17 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic78 (CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space) (T2Space TopologyByExample.AlexandroffDuplicateCantor.Space) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space))) fact515 fact444 fact483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact517 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-f-space» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact518 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact519 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic139 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact443 fact450 fact518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact520 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic119 _ _ _ («conditional_rule.sum-dyadic» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact521 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne))) fact469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact522 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic2 (TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) (TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact523 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact524 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic112 _ _ _ («conditional_rule.sum-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525 : ¬(PreconnectedSpace (sp0)) :=
  have _h933 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  have _h934 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact526 : CompactSpace (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact443 fact450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact527 : T2Space (sp0) :=
  propLogic123 _ _ _ («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (OnePoint TopologyByExample.OmegaOne))) fact444 fact454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact528 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h942 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h942
  have h943 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h942
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h943
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h942
    let h_infinite := h943
    exact (TopologyByExample.FortSpaces.not_finite))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact529 : ¬(Finite (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact530 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact531 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact532 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h952 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h952
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h952
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact533 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact534 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact531 fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact535 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact536 : ¬(Countable (sp4)) :=
  propLogic0 (Countable (sp4)) (TopologicalSpace.SeparableSpace (sp4)) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4))) fact535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact537 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact538 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1)) fact537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact539 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1)) fact539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact541 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic29 _ _ _ («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact538 fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact542 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact543 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact544 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic52 (Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum) (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3)) fact542 fact543 fact538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact545 : CompactSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact546 : T2Space TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact547 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic52 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (CompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space) (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h3 := h3)) fact545 fact546 fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact548 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact544 fact547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact549 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact550 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic81 (∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2)) fact530 fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact551 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact552 : ¬(FirstCountableTopology (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact554 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic82 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact542 fact543 fact553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact555 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact556 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic11 (FirstCountableTopology TopologyByExample.Helly.Space) (FrechetUrysohnSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space))) fact555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact557 : FrechetUrysohnSpace (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact554 fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact558 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact559 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space))) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact560 : SequentialSpace (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact558 fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact561 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ))) (SequentialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact562 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space))) fact559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact563 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact561 fact562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact564 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact565 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.Helly.Space) (TopologyByExample.RadialSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space))) fact556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact566 : TopologyByExample.RadialSpace (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact564 fact565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact567 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact568 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 (CompactSpace TopologyByExample.Helly.Space) (CountablyCompactSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space))) fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact569 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic30 (CountablyCompactSpace TopologyByExample.Helly.Space) (SequentialSpace TopologyByExample.Helly.Space) (SeqCompactSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space))) fact559 fact568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact570 : SeqCompactSpace (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact567 fact569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact571 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic25 (Finite (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2)) fact567 fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact572 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic33 _ _ _ («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact573 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic59 (TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact543 fact567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact574 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic34 (Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum) (TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space))) fact540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact575 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic19 _ _ _ («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact573 fact574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact576 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact577 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 (CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact576 fact532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact578 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact579 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact580 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic21 (CompletelyNormalSpace TopologyByExample.Helly.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) fact546 fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact581 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic39 _ _ _ («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact582 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic39 _ _ _ («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact583 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic0 (TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact584 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact585 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact586 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 (Countable TopologyByExample.Helly.Space) (TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space))) fact585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact587 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic88 (CompactSpace TopologyByExample.Helly.Space) (Countable TopologyByExample.Helly.Space) (FirstCountableTopology TopologyByExample.Helly.Space) (TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) (T2Space TopologyByExample.Helly.Space) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space))) fact545 fact546 fact555 fact586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact588 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic39 _ _ _ («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact589 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact590 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space))) fact589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact591 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic17 (LocallyConnectedSpace TopologyByExample.Helly.Space) (LocallyPathConnectedSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space))) fact590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact592 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 (CompletelyNormalSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space))) fact579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact593 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic5 (LocallyConnectedSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (ZeroDimensionalSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) fact591 fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact594 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic39 _ _ _ («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact595 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic71 (Finite (OnePoint (WithDiscreteTopology ℝ))) (SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact567 fact528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact596 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic35 (ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact543 fact595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact597 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact598 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact599 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic17 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact600 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic78 (CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ))) (T2Space (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact599 fact543 fact571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact601 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact602 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h1067 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h1066 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic85 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) h1067 fact542 fact553 fact532
  exact h1066
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact603 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic38 _ _ _ _ _ («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact542 fact545 fact602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact604 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1073 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1073
  have h1074 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1073
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1074
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1073
    let h_infinite := h1074
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact605 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 (TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact606 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 (CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) (TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ)))) fact605 fact533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact607 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic3 _ _ _ («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact608 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact609 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space))) fact608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact610 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic0 (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (PerfectlyNormalSpace TopologyByExample.Helly.Space) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space))) fact592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact611 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic12 (∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2)) fact609 fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact612 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic39 _ _ _ («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact613 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) (TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) (TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space))) fact608 fact610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact614 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic39 _ _ _ («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact615 : ¬(PreconnectedSpace (sp4)) :=
  have _h1091 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h1092 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic40 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact616 : CompactSpace (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact542 fact545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact617 : T2Space (sp4) :=
  propLogic29 _ _ _ («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.Helly.Space))) fact543 fact546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact618 : ¬(FirstCountableTopology (sp7)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact619 : ¬(SecondCountableTopology (sp7)) :=
  propLogic2 (FirstCountableTopology (sp7)) (SecondCountableTopology (sp7)) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp7))) fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact620 : ¬(Finite (sp7)) :=
  propLogic0 (Finite (sp7)) (SecondCountableTopology (sp7)) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7))) fact619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact621 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact622 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic13 (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1)) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact623 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic2 (Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) (Countable TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence))) fact622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact624 : ¬(Countable (sp7)) :=
  propLogic70 _ _ («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence))) fact623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact625 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum) (Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1)) fact621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact626 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence))) fact625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact627 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact628 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact629 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact630 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic15 (RegularSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence))) fact628 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact631 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic30 (RegularSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence) (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence))) fact629 fact630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact632 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic80 _ _ _ _ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence))) fact627 fact628 fact631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact633 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic2 (FirstCountableTopology (sp7)) (TopologicalSpace.MetrizableSpace (sp7)) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp7))) fact618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact634 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact635 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence))) fact629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact636 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence))) fact635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact637 : FrechetUrysohnSpace (sp7) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact638 : SequentialSpace (sp7) :=
  propLogic11 (FrechetUrysohnSpace (sp7)) (SequentialSpace (sp7)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7))) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact639 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic17 (TopologyByExample.CountablyTightSpace (sp7)) (SequentialSpace (sp7)) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp7))) fact638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact640 : TopologyByExample.RadialSpace (sp7) :=
  propLogic11 (FrechetUrysohnSpace (sp7)) (TopologyByExample.RadialSpace (sp7)) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp7))) fact637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact641 : SeqCompactSpace (sp7) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact642 : T1Space TopologyByExample.RationalSequence :=
  propLogic17 (T1Space TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence))) fact628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact643 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact644 : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic11 (FirstCountableTopology TopologyByExample.RationalSequence) (FrechetUrysohnSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence))) fact643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact645 : SequentialSpace TopologyByExample.RationalSequence :=
  propLogic11 (FrechetUrysohnSpace TopologyByExample.RationalSequence) (SequentialSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RationalSequence))) fact644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact646 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact647 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic83 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (NormalSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2)) fact629 fact646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact648 : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogic0 (TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) (NormalSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence))) fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact649 : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogic0 (DiscreteTopology TopologyByExample.RationalSequence) (TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence))) fact648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact650 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic31 (DiscreteTopology TopologyByExample.RationalSequence) (SequentialSpace TopologyByExample.RationalSequence) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.RationalSequence))) fact645 fact649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact651 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogic32 (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) (T1Space TopologyByExample.RationalSequence) (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)) (h2 := h2)) fact642 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact652 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic17 (TopologyByExample.HasNontrivialConvergentSequence (sp7)) (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence))) fact651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact653 : T2Space (sp7) :=
  propLogic69 _ _ _ («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence))) fact628 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact654 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic59 (TopologyByExample.ContainsBetaNat (sp7)) (SeqCompactSpace (sp7)) (T2Space (sp7)) (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp7))) fact653 fact641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact655 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic83 (∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence) (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2)) fact629 fact646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact656 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (PerfectlyNormalSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence))) fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact657 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence))) fact656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact658 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic2 (TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) (ParacompactSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence))) fact655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact659 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence))) fact658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact660 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence))) fact647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact661 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact662 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact663 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence))) fact662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact664 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact665 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic17 (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (TotallySeparatedSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence))) fact664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact666 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic66 (T2Space TopologyByExample.RationalSequence) (TotallyDisconnectedSpace TopologyByExample.RationalSequence) (WeaklyLocallyCompactSpace TopologyByExample.RationalSequence) (ZeroDimensionalSpace TopologyByExample.RationalSequence) (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence))) fact628 fact665 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact667 : ZeroDimensionalSpace (sp7) :=
  propLogic84 _ _ _ («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence))) fact666 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact668 : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogic35 (ExtremallyDisconnected TopologyByExample.RationalSequence) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) (T2Space TopologyByExample.RationalSequence) (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence))) fact628 fact650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact669 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic1 _ _ («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence))) fact668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact670 : CompletelyRegularSpace (sp7) :=
  propLogic98 _ _ _ _ («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence))) fact628 fact627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact671 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic121 (CompletelyRegularSpace (sp7)) (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (ExtremallyDisconnected (sp7)) (TopologyByExample.FSpace (sp7)) (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp7)) (h3 := h3)) fact670 fact636 fact669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact672 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := by
  have h1183 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (CompletelyNormalSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp7))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp7))
  have h1182 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) := propLogic2 (CompletelyNormalSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) h1183 fact660
  exact h1182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact673 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic21 (Countable (sp7)) (TopologyByExample.DyadicSpace (sp7)) (TopologyByExample.ScatteredSpace (sp7)) (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (sp7))) fact663 fact624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact674 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic12 (∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologyByExample.EberleinCompactSpace (sp7)) (TopologicalSpace.MetrizableSpace (sp7)) (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp7)) (h2 := h2)) fact636 fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact675 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic35 (TopologyByExample.CorsonCompactSpace (sp7)) (TopologicalSpace.MetrizableSpace (sp7)) (TopologicalSpace.SeparableSpace (sp7)) (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp7))) fact634 fact633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact676 : T1Space (sp7) :=
  propLogic68 _ _ («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence))) fact642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact677 : TotallyDisconnectedSpace (sp7) :=
  propLogic65 (TopologyByExample.ScatteredSpace (sp7)) (T1Space (sp7)) (TotallyDisconnectedSpace (sp7)) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp7))) fact663 fact676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact678 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact679 : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogic0 (CountablyCompactSpace TopologyByExample.RationalSequence) (TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence))) fact678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact680 : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogic0 (CompactSpace TopologyByExample.RationalSequence) (CountablyCompactSpace TopologyByExample.RationalSequence) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence))) fact679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact681 : ¬(DiscreteTopology (sp7)) :=
  propLogic41 _ _ («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence))) fact680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact682 : ¬(PreconnectedSpace (sp7)) :=
  propLogic35 (PreconnectedSpace (sp7)) (DiscreteTopology (sp7)) (TotallyDisconnectedSpace (sp7)) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7))) fact677 fact681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact683 : CompactSpace (sp7) :=
  propLogic46 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact684 : Subsingleton Unit := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact685 : Finite Unit :=
  propLogic17 (Finite Unit) (Subsingleton Unit) (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact686 : Countable Unit :=
  propLogic17 (Countable Unit) (Finite Unit) (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Unit))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact687 : Cardinal.mk Unit < Cardinal.continuum :=
  propLogic17 (Cardinal.mk Unit < Cardinal.continuum) (Countable Unit) (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Unit))) fact686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact688 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogic17 (Cardinal.mk Unit ≤ Cardinal.continuum) (Cardinal.mk Unit < Cardinal.continuum) (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Unit)) (h1 := h1)) fact687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact689 : SecondCountableTopology Unit :=
  propLogic11 (Finite Unit) (SecondCountableTopology Unit) (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact690 : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic11 (SecondCountableTopology Unit) (TopologyByExample.WeightAtMostContinuum Unit) (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit))) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact691 : DiscreteTopology Unit :=
  propLogic17 (DiscreteTopology Unit) (Subsingleton Unit) (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact692 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic11 (DiscreteTopology Unit) (TopologicalSpace.MetrizableSpace Unit) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit))) fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact693 : TopologicalSpace.SeparableSpace Unit :=
  propLogic11 (SecondCountableTopology Unit) (TopologicalSpace.SeparableSpace Unit) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit))) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact694 : IndiscreteTopology Unit :=
  propLogic17 (IndiscreteTopology Unit) (Subsingleton Unit) (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact695 : PreirreducibleSpace Unit :=
  propLogic17 (PreirreducibleSpace Unit) (IndiscreteTopology Unit) (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (Unit))) fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact696 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic17 (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (PreirreducibleSpace Unit) (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (Unit))) fact695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact697 : FirstCountableTopology Unit :=
  propLogic17 (FirstCountableTopology Unit) (SecondCountableTopology Unit) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit))) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact698 : FrechetUrysohnSpace Unit :=
  propLogic11 (FirstCountableTopology Unit) (FrechetUrysohnSpace Unit) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit))) fact697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact699 : SequentialSpace Unit :=
  propLogic11 (FrechetUrysohnSpace Unit) (SequentialSpace Unit) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Unit))) fact698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact700 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogic17 (TopologyByExample.HereditarilySeparableSpace Unit) (SecondCountableTopology Unit) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit))) fact689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact701 : TopologyByExample.CountablyTightSpace Unit :=
  propLogic17 (TopologyByExample.CountablyTightSpace Unit) (TopologyByExample.HereditarilySeparableSpace Unit) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Unit))) fact700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact702 : TopologyByExample.RadialSpace Unit :=
  propLogic11 (FrechetUrysohnSpace Unit) (TopologyByExample.RadialSpace Unit) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Unit))) fact698
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact703 : SeqCompactSpace Unit :=
  propLogic11 (IndiscreteTopology Unit) (SeqCompactSpace Unit) (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit))) fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact704 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic13 (Finite Unit) (TopologyByExample.HasNontrivialConvergentSequence Unit) (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact705 : PerfectlyNormalSpace Unit :=
  propLogic11 (IndiscreteTopology Unit) (PerfectlyNormalSpace Unit) (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit))) fact694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact706 : CompletelyNormalSpace Unit :=
  propLogic17 (CompletelyNormalSpace Unit) (PerfectlyNormalSpace Unit) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit))) fact705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact707 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic34 (CompletelyNormalSpace Unit) (TopologyByExample.ContainsBetaNat Unit) (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Unit))) fact706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact708 : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogic17 (TopologyByExample.HereditarilyParacompactSpace Unit) (TopologicalSpace.MetrizableSpace Unit) (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Unit))) fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact709 : TopologyByExample.ScatteredSpace Unit :=
  propLogic11 (DiscreteTopology Unit) (TopologyByExample.ScatteredSpace Unit) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit))) fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact710 : ZeroDimensionalSpace Unit :=
  propLogic11 (DiscreteTopology Unit) (ZeroDimensionalSpace Unit) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit))) fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact711 : ExtremallyDisconnected Unit :=
  propLogic11 (DiscreteTopology Unit) (ExtremallyDisconnected Unit) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit))) fact691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact712 : TopologyByExample.FSpace Unit :=
  propLogic11 (ExtremallyDisconnected Unit) (TopologyByExample.FSpace Unit) (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Unit))) fact711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact713 : CompactSpace Unit :=
  propLogic17 (CompactSpace Unit) (Finite Unit) (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Unit))) fact685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact714 : T2Space Unit :=
  propLogic11 (TopologicalSpace.MetrizableSpace Unit) (T2Space Unit) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Unit))) fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact715 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1265 : (CompactSpace Unit) → (T2Space Unit) → (Countable Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2 h3
      let : CompactSpace Unit := h1
      let : T2Space Unit := h2
      let : Countable Unit := h3
      exact («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h1260 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic87 (CompactSpace Unit) (Countable Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (T2Space Unit) h1265 fact713 fact714 fact686
    exact h1260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact716 : TopologyByExample.DyadicSpace Unit :=
  propLogic16 (CompactSpace Unit) (TopologyByExample.DyadicSpace Unit) (TopologicalSpace.MetrizableSpace Unit) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Unit))) fact713 fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact717 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogic16 (CompactSpace Unit) (TopologyByExample.EberleinCompactSpace Unit) (TopologicalSpace.MetrizableSpace Unit) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Unit))) fact713 fact692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact718 : TopologyByExample.CorsonCompactSpace Unit :=
  propLogic17 (TopologyByExample.CorsonCompactSpace Unit) (TopologyByExample.EberleinCompactSpace Unit) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit))) fact717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact719 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic17 (TopologyByExample.BiconnectedSpace Unit) (Subsingleton Unit) (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit))) fact684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact720 : PreconnectedSpace Unit :=
  propLogic11 (TopologyByExample.BiconnectedSpace Unit) (PreconnectedSpace Unit) (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Unit))) fact719
-- 0000000000000010000010100000: sum(stone-cech-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact3, fact7, fact10, fact12, fact16, fact6, fact17, fact21, fact25, fact28, fact32, fact33, fact34, fact41, fact42, fact43, fact45, fact46, fact48, fact50, fact57, fact59, fact61, fact63, fact65, fact69, fact70, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  Core.mk_realises 5259264 (dec_false fact3) (dec_false fact7) (dec_false fact10) (dec_false fact12) (dec_false fact16) (dec_false fact6) (dec_false fact17) (dec_false fact21) (dec_false fact25) (dec_false fact28) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_true fact57) (dec_false fact59) (dec_true fact61) (dec_false fact63) (dec_false fact65) (dec_false fact69) (dec_false fact70) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact72, fact73⟩, realises5⟩
-- 0000000000000110000010000000: sum(cantor-set, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact76, fact80, fact82, fact83, fact86, fact79, fact87, fact89, fact92, fact98, fact101, fact103, fact104, fact111, fact112, fact114, fact117, fact118, fact120, fact123, fact127, fact133, fact137, fact140, fact141, fact144, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  Core.mk_realises 1073152 (dec_false fact76) (dec_false fact80) (dec_false fact82) (dec_false fact83) (dec_false fact86) (dec_false fact79) (dec_false fact87) (dec_false fact89) (dec_false fact92) (dec_false fact98) (dec_false fact101) (dec_false fact103) (dec_false fact104) (dec_true fact111) (dec_true fact112) (dec_false fact114) (dec_false fact117) (dec_false fact118) (dec_false fact120) (dec_false fact123) (dec_true fact127) (dec_false fact133) (dec_false fact137) (dec_false fact140) (dec_false fact141) (dec_false fact144) (dec_false fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact147, fact148⟩, realises9⟩
-- 0000000011111100000010000000: sum(double-arrow, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact151, fact163, fact165, fact167, fact170, fact162, fact175, fact178, fact186, fact193, fact203, fact206, fact211, fact218, fact224, fact228, fact234, fact235, fact238, fact242, fact250, fact253, fact254, fact258, fact260, fact263, fact265, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  Core.mk_realises 1064704 (dec_false fact151) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact170) (dec_false fact162) (dec_false fact175) (dec_false fact178) (dec_true fact186) (dec_true fact193) (dec_true fact203) (dec_true fact206) (dec_true fact211) (dec_true fact218) (dec_false fact224) (dec_false fact228) (dec_false fact234) (dec_false fact235) (dec_false fact238) (dec_false fact242) (dec_true fact250) (dec_false fact253) (dec_false fact254) (dec_false fact258) (dec_false fact260) (dec_false fact263) (dec_false fact265) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact277, fact278⟩, realises36⟩
-- 0000000011111100110010000010: sum(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact281, fact283, fact284, fact285, fact287, fact282, fact288, fact289, fact292, fact294, fact296, fact298, fact302, fact304, fact309, fact310, fact312, fact315, fact316, fact318, fact320, fact323, fact326, fact327, fact329, fact331, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  Core.mk_realises 68370176 (dec_false fact281) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact287) (dec_false fact282) (dec_false fact288) (dec_false fact289) (dec_true fact292) (dec_true fact294) (dec_true fact296) (dec_true fact298) (dec_true fact302) (dec_true fact304) (dec_false fact309) (dec_false fact310) (dec_true fact312) (dec_true fact315) (dec_false fact316) (dec_false fact318) (dec_true fact320) (dec_false fact323) (dec_false fact326) (dec_false fact327) (dec_false fact329) (dec_false fact331) (dec_true fact332) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact334, fact335⟩, realises47⟩
-- 0001000000000010000000000001: beta-half-line-identified-pair
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)) ∧ (PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := ⟨fact339, fact342, fact344, fact345, fact348, fact341, fact340, fact349, fact352, fact354, fact355, fact351, fact350, fact356, fact343, fact358, fact359, fact357, fact360, fact361, fact364, fact365, fact338, fact366, fact347, fact368, fact367, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (TopologyByExample.BetaHalfLineIdentifiedPair.Space) = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  Core.mk_realises 134234120 (dec_false fact339) (dec_false fact342) (dec_false fact344) (dec_true fact345) (dec_false fact348) (dec_false fact341) (dec_false fact340) (dec_false fact349) (dec_false fact352) (dec_false fact354) (dec_false fact355) (dec_false fact351) (dec_false fact350) (dec_false fact356) (dec_true fact343) (dec_false fact358) (dec_false fact359) (dec_false fact357) (dec_false fact360) (dec_false fact361) (dec_false fact364) (dec_false fact365) (dec_false fact338) (dec_false fact366) (dec_false fact347) (dec_false fact368) (dec_false fact367) (dec_true fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134234120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.BetaHalfLineIdentifiedPair.Space), inferInstance, ⟨fact346, fact336⟩, realises59⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact369, fact371, fact372, fact375, fact376, fact370, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false fact369) (dec_false fact371) (dec_false fact372) (dec_true fact375) (dec_false fact376) (dec_false fact370) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact399, fact400⟩, realises66⟩
-- 0001011000000110000010001000: cantor-cube-continuum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(Finite TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeContinuum.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeContinuum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeContinuum.Space, @OrderTopology TopologyByExample.CantorCubeContinuum.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeContinuum.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space)) := ⟨fact402, fact407, fact408, fact409, fact412, fact413, fact414, fact415, fact416, fact418, fact419, fact420, fact406, fact401, fact404, fact411, fact421, fact410, fact422, fact423, fact424, fact426, fact428, fact429, fact430, fact432, fact431, fact433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow (TopologyByExample.CantorCubeContinuum.Space) = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  Core.mk_realises 17850472 (dec_false fact402) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact412) (dec_true fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact406) (dec_true fact401) (dec_true fact404) (dec_false fact411) (dec_false fact421) (dec_false fact410) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact426) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact432) (dec_false fact431) (dec_false fact433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeContinuum.Space), inferInstance, ⟨fact403, fact405⟩, realises91⟩
-- 0011000000011100010010000000: sum(alexandroff-duplicate-cantor, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact438, fact440, fact448, fact456, fact459, fact439, fact460, fact467, fact470, fact471, fact474, fact478, fact482, fact484, fact489, fact494, fact497, fact500, fact502, fact505, fact511, fact514, fact517, fact519, fact520, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  Core.mk_realises 1193996 (dec_false fact438) (dec_false fact440) (dec_true fact448) (dec_true fact456) (dec_false fact459) (dec_false fact439) (dec_false fact460) (dec_false fact467) (dec_false fact470) (dec_false fact471) (dec_false fact474) (dec_true fact478) (dec_true fact482) (dec_true fact484) (dec_false fact489) (dec_false fact494) (dec_false fact497) (dec_true fact500) (dec_false fact502) (dec_false fact505) (dec_true fact511) (dec_false fact514) (dec_false fact517) (dec_false fact519) (dec_false fact520) (dec_false fact523) (dec_false fact524) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193996 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact526, fact527⟩, realises104⟩
-- 0011000011111100000000000000: sum(fort-uncountable, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact529, fact536, fact541, fact548, fact549, fact535, fact551, fact552, fact557, fact560, fact563, fact566, fact570, fact572, fact575, fact578, fact581, fact582, fact584, fact588, fact594, fact597, fact601, fact603, fact607, fact612, fact614, fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (16140 : Nat).testBit i.val) :=
  Core.mk_realises 16140 (dec_false fact529) (dec_false fact536) (dec_true fact541) (dec_true fact548) (dec_false fact549) (dec_false fact535) (dec_false fact551) (dec_false fact552) (dec_true fact557) (dec_true fact560) (dec_true fact563) (dec_true fact566) (dec_true fact570) (dec_true fact572) (dec_false fact575) (dec_false fact578) (dec_false fact581) (dec_false fact582) (dec_false fact584) (dec_false fact588) (dec_false fact594) (dec_false fact597) (dec_false fact601) (dec_false fact603) (dec_false fact607) (dec_false fact612) (dec_false fact614) (dec_false fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16140 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact616, fact617⟩, realises112⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨fact620, fact624, fact626, fact632, fact633, fact634, fact636, fact618, fact637, fact638, fact639, fact640, fact641, fact652, fact654, fact657, fact659, fact660, fact661, fact663, fact667, fact669, fact671, fact672, fact673, fact674, fact675, fact682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false fact620) (dec_false fact624) (dec_true fact626) (dec_true fact632) (dec_false fact633) (dec_true fact634) (dec_true fact636) (dec_false fact618) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_true fact641) (dec_true fact652) (dec_false fact654) (dec_false fact657) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact663) (dec_true fact667) (dec_false fact669) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨fact683, fact653⟩, realises163⟩
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨fact685, fact686, fact688, fact690, fact692, fact693, fact696, fact697, fact698, fact699, fact701, fact702, fact703, fact704, fact707, fact705, fact708, fact706, fact700, fact709, fact710, fact711, fact712, fact715, fact716, fact717, fact718, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true fact685) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_true fact692) (dec_true fact693) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_true fact699) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704) (dec_false fact707) (dec_true fact705) (dec_true fact708) (dec_true fact706) (dec_true fact700) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_true fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨fact713, fact714⟩, realises178⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
