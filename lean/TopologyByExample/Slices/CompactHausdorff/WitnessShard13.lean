/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Slices.CompactHausdorff.WitnessShared00
import TopologyByExample.Slices.CompactHausdorff.WitnessShared01
import TopologyByExample.Slices.CompactHausdorff.WitnessShared02
import TopologyByExample.Slices.CompactHausdorff.WitnessShared03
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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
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
import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp1 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp2 := (TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp3 := ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)
private noncomputable abbrev sp6 := OnePoint TopologyByExample.RationalSequence
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
private theorem fact0 : ¬(Finite (sp3)) :=
  propLogic60 _ _ _ Shared01.fact81 («conditional_rule.sum-finite» (X := (sp4)) (Y := (Circle)))
private theorem fact1 : T1Space (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact170 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact2 : T1Space (sp6) :=
  propLogic135 _ _ Shared01.fact184 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem fact3 : T1Space (sp4) :=
  propLogic89 _ _ _ fact1 fact2 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact4 : T1Space (sp3) :=
  propLogic64 _ _ _ fact3 Shared01.fact108 («conditional_rule.sum-t1» (X := (sp4)) (Y := (Circle)))
private theorem fact5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact109 («conditional_rule.sum-totally-path-disconnected» (X := (sp4)) (Y := (Circle)))
private theorem fact6 : ¬(Countable (sp3)) :=
  propLogic32 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact7 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact8 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact7 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact9 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
private theorem fact10 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic1 _ _ fact9 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact11 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic135 _ _ fact10 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact12 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic89 _ _ _ fact8 fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact13 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic64 _ _ _ fact12 Shared01.fact72 («conditional_rule.sum-cardinality-at-most-c» (X := (sp4)) (Y := (Circle)))
private theorem fact14 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact15 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic136 _ _ _ _ Shared01.fact181 Shared01.fact180 Shared01.fact187 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact16 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic89 _ _ _ fact14 fact15 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact17 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic64 _ _ _ fact16 Shared01.fact110 («conditional_rule.sum-weight-at-most-c» (X := (sp4)) (Y := (Circle)))
private theorem fact18 : ¬(FirstCountableTopology (sp6)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
private theorem fact19 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp6)))
private theorem fact20 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic93 _ _ _ fact19 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact21 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic62 _ _ _ fact20 («conditional_rule.sum-metrizable» (X := (sp4)) (Y := (Circle)))
private theorem fact22 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact166 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact23 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic135 _ _ Shared01.fact178 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
private theorem fact24 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic89 _ _ _ fact22 fact23 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact25 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic64 _ _ _ fact24 Shared01.fact105 («conditional_rule.sum-separable» (X := (sp4)) (Y := (Circle)))
private theorem fact26 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
private theorem fact27 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ Shared01.fact178 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact28 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic135 _ _ fact27 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact29 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic89 _ _ _ fact26 fact28 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact30 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic64 _ _ _ fact29 Shared01.fact85 («conditional_rule.sum-countable-chain-condition» (X := (sp4)) (Y := (Circle)))
private theorem fact31 : ¬(FirstCountableTopology (sp4)) :=
  propLogic93 _ _ _ fact18 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact32 : ¬(FirstCountableTopology (sp3)) :=
  propLogic62 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (Circle)))
private theorem fact33 : FirstCountableTopology (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact163 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact34 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic7 _ _ fact33 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact35 : FrechetUrysohnSpace (sp6) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem fact36 : FrechetUrysohnSpace (sp4) :=
  propLogic89 _ _ _ fact34 fact35 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact37 : FrechetUrysohnSpace (sp3) :=
  propLogic64 _ _ _ fact36 Shared01.fact98 («conditional_rule.sum-frechet-urysohn» (X := (sp4)) (Y := (Circle)))
private theorem fact38 : SequentialSpace (ℕ → Bool) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact39 : SequentialSpace (sp6) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)))
private theorem fact40 : SequentialSpace (sp4) :=
  propLogic89 _ _ _ fact38 fact39 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact41 : SequentialSpace (sp3) :=
  propLogic64 _ _ _ fact40 Shared01.fact106 («conditional_rule.sum-sequential» (X := (sp4)) (Y := (Circle)))
private theorem fact42 : SecondCountableTopology (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact162 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact43 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact44 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact45 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp6)))
private theorem fact46 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic89 _ _ _ fact44 fact45 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact47 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic64 _ _ _ fact46 Shared01.fact90 («conditional_rule.sum-countable-tightness» (X := (sp4)) (Y := (Circle)))
private theorem fact48 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact49 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h92 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h91 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic7 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact48 h92
    exact h91
private theorem fact50 : TopologyByExample.RadialSpace (sp6) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact51 : TopologyByExample.RadialSpace (sp4) :=
  propLogic89 _ _ _ fact49 fact50 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact52 : TopologyByExample.RadialSpace (sp3) :=
  propLogic64 _ _ _ fact51 Shared01.fact103 («conditional_rule.sum-radial» (X := (sp4)) (Y := (Circle)))
private theorem fact53 : SeqCompactSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact54 : SeqCompactSpace (sp6) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem fact55 : SeqCompactSpace (sp4) :=
  propLogic89 _ _ _ fact53 fact54 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact56 : SeqCompactSpace (sp3) :=
  propLogic64 _ _ _ fact55 Shared01.fact107 («conditional_rule.sum-sequentially-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact57 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic66 _ _ _ Shared01.fact96 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp4)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h109 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h108 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact48 h109
    exact h108
private theorem fact59 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact60 : T2Space (sp6) :=
  propLogic91 _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem fact61 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic17 _ _ _ fact60 fact54 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact62 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic96 _ _ _ fact59 fact61 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact63 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic67 _ _ _ fact62 Shared01.fact78 («conditional_rule.sum-contains-beta-nat» (X := (sp4)) (Y := (Circle)))
private theorem fact64 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ Shared01.fact178 Shared01.fact177 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact65 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact66 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic68 _ _ fact65 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact67 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic93 _ _ _ fact66 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact68 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic62 _ _ _ fact67 («conditional_rule.sum-perfectly-normal» (X := (sp4)) (Y := (Circle)))
private theorem fact69 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact70 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic68 _ _ fact69 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact71 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic93 _ _ _ fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact72 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic62 _ _ _ fact71 («conditional_rule.sum-hereditarily-paracompact» (X := (sp4)) (Y := (Circle)))
private theorem fact73 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic68 _ _ Shared01.fact179 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact74 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic93 _ _ _ fact73 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact75 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic62 _ _ _ fact74 («conditional_rule.sum-completely-normal» (X := (sp4)) (Y := (Circle)))
private theorem fact76 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem fact77 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic93 _ _ _ fact76 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic62 _ _ _ fact77 («conditional_rule.sum-hereditarily-separable» (X := (sp4)) (Y := (Circle)))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact104 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (Circle)))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact111 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (Circle)))
private theorem fact81 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic60 _ _ _ Shared01.fact95 («conditional_rule.sum-extremally-disconnected» (X := (sp4)) (Y := (Circle)))
private theorem fact82 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic60 _ _ _ Shared01.fact97 («conditional_rule.sum-f-space» (X := (sp4)) (Y := (Circle)))
private theorem fact83 : CompactSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact149 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact84 : CompactSpace (sp6) :=
  propLogic90 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact85 : CompactSpace (sp4) :=
  propLogic89 _ _ _ fact83 fact84 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact86 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic69 _ _ _ _ _ fact85 Shared01.fact68 Shared01.fact100 («conditional_rule.sum-linearly-orderable-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact87 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic135 _ _ Shared01.fact183 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem fact88 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic20 _ _ fact9 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact89 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact90 : ¬(Countable (sp6)) :=
  propLogic138 _ _ fact89 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem fact91 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic4 _ _ _ fact87 fact90 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (sp6)))
private theorem fact92 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic93 _ _ _ fact91 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact93 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic62 _ _ _ fact92 («conditional_rule.sum-dyadic» (X := (sp4)) (Y := (Circle)))
private theorem fact94 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic21 _ _ _ fact28 fact19 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp6)) (h2 := h2))
private theorem fact95 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic93 _ _ _ fact94 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact96 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic62 _ _ _ fact95 («conditional_rule.sum-eberlein-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact97 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic8 _ _ _ fact23 fact19 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp6)))
private theorem fact98 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic93 _ _ _ fact97 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact99 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic62 _ _ _ fact98 («conditional_rule.sum-corson-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact100 : ¬(PreconnectedSpace (sp3)) :=
  have h189 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h189
  have _h188 : Nonempty (sp4) := inferInstance
  have _h190 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (Circle)))
private theorem fact101 : CompactSpace (sp3) :=
  propLogic64 _ _ _ fact85 Shared01.fact68 («conditional_rule.sum-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact102 : T2Space (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact169 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact103 : T2Space (sp4) :=
  propLogic89 _ _ _ fact102 fact60 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact104 : T2Space (sp3) :=
  propLogic64 _ _ _ fact103 Shared01.fact70 («conditional_rule.sum-t2» (X := (sp4)) (Y := (Circle)))
private theorem fact105 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact106 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact107 : ¬(Finite (sp4)) :=
  propLogic88 _ _ _ fact106 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact108 : NormalSpace (ℕ → Bool) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact109 : NormalSpace (sp6) :=
  propLogic147 _ _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact110 : NormalSpace (sp4) :=
  propLogic89 _ _ _ fact108 fact109 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact111 : ¬(Countable (sp4)) :=
  propLogic149 _ _ _ _ fact3 fact110 fact67 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp4)))
private theorem fact112 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 _ _ _ fact53 fact106 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact113 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic95 _ _ _ fact112 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact114 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic81 _ _ Shared03.fact153 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact115 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic88 _ _ _ fact114 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact116 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact151 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact117 : ZeroDimensionalSpace (sp6) :=
  propLogic98 _ _ _ Shared01.fact188 Shared01.fact181 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact118 : ZeroDimensionalSpace (sp4) :=
  propLogic89 _ _ _ fact116 fact117 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact119 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact53 fact106 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact120 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact102 fact119 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact121 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic88 _ _ _ fact120 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact122 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact152 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact123 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact122 fact102 fact112 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact124 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic88 _ _ _ fact123 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h240 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h239 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) fact73 h240
  exact h239
private theorem fact126 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ fact83 fact84 fact125 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact127 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact172 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact128 : TotallyDisconnectedSpace (sp6) :=
  propLogic25 _ _ _ fact87 fact2 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp6)))
private theorem fact129 : TotallyDisconnectedSpace (sp4) :=
  propLogic89 _ _ _ fact127 fact128 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact130 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic81 _ _ Shared03.fact153 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact131 : ¬(DiscreteTopology (sp4)) :=
  propLogic88 _ _ _ fact130 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact132 : ¬(PreconnectedSpace (sp4)) :=
  propLogic8 _ _ _ fact129 fact131 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact133 : ¬(Finite (sp5)) :=
  propLogic88 _ _ _ fact106 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact134 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact214 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact135 : ¬(Countable (sp5)) :=
  propLogic12 _ _ fact134 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact136 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic93 _ _ _ Shared01.fact191 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact137 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic89 _ _ _ fact14 Shared01.fact199 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact138 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact218 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact139 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic93 _ _ _ Shared01.fact201 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact140 : ¬(FirstCountableTopology (sp5)) :=
  propLogic93 _ _ _ Shared01.fact207 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact141 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact210 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact142 : ¬(SequentialSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact220 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact143 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact202 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact144 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact209 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact145 : ¬(SeqCompactSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact208 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact146 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic95 _ _ _ fact112 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact147 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic119 _ _ _ Shared01.fact198 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact148 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact217 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact149 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact213 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact150 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact193 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact151 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact215 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic88 _ _ _ fact114 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact153 : ZeroDimensionalSpace (sp5) :=
  propLogic89 _ _ _ fact116 Shared01.fact221 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact154 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic88 _ _ _ fact120 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact155 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic88 _ _ _ fact123 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact156 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ fact83 Shared01.fact192 Shared01.fact216 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact157 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact204 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact158 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact205 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact159 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic93 _ _ _ Shared01.fact200 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact160 : ¬(PreconnectedSpace (sp5)) :=
  have _h309 : Nonempty (ℕ → Bool) := inferInstance
  have _h310 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact161 : CompactSpace (sp5) :=
  propLogic89 _ _ _ fact83 Shared01.fact192 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact162 : T2Space (sp5) :=
  propLogic89 _ _ _ fact102 Shared01.fact195 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact163 : ¬(Finite (sp7)) :=
  propLogic88 _ _ _ fact106 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact164 : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem fact165 : CompactSpace (sp7) :=
  propLogic89 _ _ _ fact83 fact164 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact166 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem fact167 : ¬(SeqCompactSpace (sp7)) :=
  propLogic93 _ _ _ fact166 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact168 : ¬(Countable (sp7)) :=
  propLogic50 _ _ _ fact165 fact167 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (sp7)))
private theorem fact169 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem fact170 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact171 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic53 _ _ _ fact169 fact170 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem fact172 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic93 _ _ _ fact171 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact173 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
private theorem fact174 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem fact175 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem fact176 : RegularSpace (Ultrafilter ℕ) :=
  propLogic33 _ _ _ fact174 fact175 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem fact177 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic15 _ _ _ fact173 fact176 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact178 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic89 _ _ _ fact14 fact177 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact179 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
private theorem fact180 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact181 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)))
private theorem fact182 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic93 _ _ _ fact181 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact183 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic89 _ _ _ fact22 fact173 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact184 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)))
private theorem fact185 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic89 _ _ _ fact26 fact184 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact186 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ _ fact164 fact174 fact171 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
private theorem fact187 : ¬(FirstCountableTopology (sp7)) :=
  propLogic93 _ _ _ fact186 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact188 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic39 _ _ _ _ fact164 fact174 fact166 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact189 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact188 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)))
private theorem fact190 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic93 _ _ _ fact189 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact191 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem fact192 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic21 _ _ _ fact191 fact166 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact193 : ¬(SequentialSpace (sp7)) :=
  propLogic93 _ _ _ fact192 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact194 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem fact195 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ fact194 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem fact196 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact169 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem fact197 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
private theorem fact198 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic36 _ _ _ _ _ fact195 fact164 fact174 fact197 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem fact199 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic20 _ _ fact198 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact200 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic93 _ _ _ fact199 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact201 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic93 _ _ _ fact188 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact202 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic95 _ _ _ fact112 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact203 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic119 _ _ _ fact198 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact204 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic93 _ _ _ fact180 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact205 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ _ fact174 fact179 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact206 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic93 _ _ _ fact205 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact207 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic93 _ _ _ fact179 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact208 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact209 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic93 _ _ _ fact208 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact210 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic88 _ _ _ fact114 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact211 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic25 _ _ _ fact194 fact174 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
private theorem fact212 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
private theorem fact213 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic40 _ _ _ _ fact174 fact212 fact175 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
private theorem fact214 : ZeroDimensionalSpace (sp7) :=
  propLogic89 _ _ _ fact116 fact213 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact215 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic88 _ _ _ fact120 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact216 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic88 _ _ _ fact123 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h410 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h409 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) fact179 h410
  exact h409
private theorem fact218 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ fact83 fact164 fact217 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact219 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ _ fact194 fact174 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem fact220 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic37 _ _ fact219 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)))
private theorem fact221 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic44 _ _ _ fact197 fact220 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact222 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic93 _ _ _ fact221 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact223 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic21 _ _ _ fact184 fact181 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact224 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic93 _ _ _ fact223 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact225 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact173 fact181 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)))
private theorem fact226 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic93 _ _ _ fact225 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact227 : TotallyDisconnectedSpace (sp7) :=
  propLogic89 _ _ _ fact127 fact212 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact228 : ¬(DiscreteTopology (sp7)) :=
  propLogic88 _ _ _ fact130 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact229 : ¬(PreconnectedSpace (sp7)) :=
  propLogic8 _ _ _ fact227 fact228 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7)))
private theorem fact230 : T2Space (sp7) :=
  propLogic89 _ _ _ fact102 fact174 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact231 : ¬(Finite (sp2)) :=
  propLogic88 _ _ _ Shared00.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact232 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic138 _ _ Shared02.fact195 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact233 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic93 _ _ _ fact232 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact234 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact233 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact235 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact236 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic89 _ _ _ Shared00.fact74 fact235 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact237 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic90 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact238 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic91 _ _ _ Shared02.fact196 Shared02.fact199 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact239 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic26 _ _ _ _ fact237 fact238 fact235 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3))
private theorem fact240 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic89 _ _ _ Shared00.fact106 fact239 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact241 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact82 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact242 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic138 _ _ Shared02.fact188 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact243 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic93 _ _ _ fact242 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact244 : ¬(FirstCountableTopology (sp2)) :=
  propLogic88 _ _ _ Shared00.fact96 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact245 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact86 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact246 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact247 : ¬(SequentialSpace (sp2)) :=
  propLogic93 _ _ _ fact246 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact248 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
private theorem fact249 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic92 _ _ _ Shared02.fact197 Shared02.fact192 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h470 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h467 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic6 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact248 fact249 h470
  exact h467
private theorem fact251 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic93 _ _ _ fact250 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact252 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact104 («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact253 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic94 _ _ Shared02.fact191 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact254 : SeqCompactSpace (sp2) :=
  propLogic89 _ _ _ Shared00.fact97 fact253 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact255 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic95 _ _ _ Shared00.fact98 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact256 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact257 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic96 _ _ _ Shared00.fact85 fact256 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact258 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact103 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact259 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact99 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact260 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact76 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact261 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact100 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact262 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic135 _ _ Shared02.fact194 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact263 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic89 _ _ _ Shared00.fact77 fact262 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact264 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic98 _ _ _ Shared02.fact200 Shared02.fact199 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact265 : ZeroDimensionalSpace (sp2) :=
  propLogic89 _ _ _ Shared00.fact107 fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact266 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic88 _ _ _ Shared00.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact267 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact268 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic99 _ _ _ _ _ Shared00.fact75 fact237 Shared00.fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact269 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact81 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact270 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact92 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact271 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic88 _ _ _ Shared00.fact87 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact272 : ¬(PreconnectedSpace (sp2)) :=
  have _h513 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  have _h514 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact273 : CompactSpace (sp2) :=
  propLogic89 _ _ _ Shared00.fact75 fact237 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact274 : T2Space (sp2) :=
  propLogic89 _ _ _ Shared00.fact78 fact238 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact275 : ¬(Finite (sp0)) :=
  propLogic88 _ _ _ Shared02.fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact276 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact132 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact277 : ¬(Countable (sp0)) :=
  propLogic12 _ _ fact276 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact278 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic88 _ _ _ Shared02.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact279 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic88 _ _ _ Shared02.fact118 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact280 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact148 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact281 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ Shared02.fact135 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact282 : ¬(FirstCountableTopology (sp0)) :=
  propLogic88 _ _ _ Shared02.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact283 : FrechetUrysohnSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact130 fact35 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact284 : SequentialSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact136 fact39 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact285 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact137 fact45 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact286 : TopologyByExample.RadialSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact131 fact50 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact287 : SeqCompactSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact134 fact54 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact288 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic95 _ _ _ Shared02.fact143 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact289 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic96 _ _ _ Shared02.fact129 fact61 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact290 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact149 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact291 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic93 _ _ _ fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact292 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic93 _ _ _ fact73 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact293 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact146 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact294 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact123 fact87 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact295 : ZeroDimensionalSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact124 fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact296 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic88 _ _ _ Shared02.fact142 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact297 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact144 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact298 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic99 _ _ _ _ _ Shared02.fact116 fact84 Shared02.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact299 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic88 _ _ _ Shared02.fact139 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact300 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic93 _ _ _ fact94 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact301 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic93 _ _ _ fact97 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact302 : TotallyDisconnectedSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact151 fact128 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact303 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ Shared02.fact116 Shared02.fact140 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact304 : ¬(DiscreteTopology (sp0)) :=
  propLogic88 _ _ _ fact303 («conditional_rule.sum-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact305 : ¬(PreconnectedSpace (sp0)) :=
  propLogic8 _ _ _ fact302 fact304 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)))
private theorem fact306 : CompactSpace (sp0) :=
  propLogic89 _ _ _ Shared02.fact116 fact84 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact307 : T2Space (sp0) :=
  propLogic89 _ _ _ Shared02.fact117 fact60 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact308 : ¬(Finite (sp1)) :=
  propLogic62 _ _ _ Shared00.fact60 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact309 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic62 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact310 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact309 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact311 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic64 _ _ _ Shared00.fact40 fact11 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact312 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic64 _ _ _ Shared00.fact73 fact15 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact313 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic62 _ _ _ Shared00.fact51 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact314 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared00.fact52 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact315 : ¬(FirstCountableTopology (sp1)) :=
  propLogic62 _ _ _ Shared00.fact50 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact316 : FrechetUrysohnSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact54 fact35 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact317 : SequentialSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact55 fact39 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact318 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact56 fact45 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact319 : TopologyByExample.RadialSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact69 fact50 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact320 : SeqCompactSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact46 fact54 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact321 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic71 _ _ _ Shared00.fact63 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact322 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic67 _ _ _ Shared00.fact47 fact61 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact323 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic62 _ _ _ Shared00.fact68 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact324 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic60 _ _ _ fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact325 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic60 _ _ _ fact73 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact326 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic62 _ _ _ Shared00.fact66 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact327 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact70 fact87 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact328 : ZeroDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact43 fact117 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact329 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic62 _ _ _ Shared00.fact62 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact330 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic62 _ _ _ Shared00.fact64 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact331 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic85 _ _ _ _ _ Shared00.fact41 fact84 Shared00.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact332 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic62 _ _ _ Shared00.fact59 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact333 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic60 _ _ _ fact94 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact334 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic60 _ _ _ fact97 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact335 : TotallyDisconnectedSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact72 fact128 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact336 : ¬(DiscreteTopology (sp1)) :=
  propLogic62 _ _ _ Shared00.fact58 («conditional_rule.sum-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact337 : ¬(PreconnectedSpace (sp1)) :=
  propLogic8 _ _ _ fact335 fact336 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact338 : CompactSpace (sp1) :=
  propLogic64 _ _ _ Shared00.fact41 fact84 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact339 : T2Space (sp1) :=
  propLogic64 _ _ _ Shared00.fact45 fact60 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact340 : ¬(SecondCountableTopology (sp6)) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp6)))
private theorem fact341 : ¬(Finite (sp6)) :=
  propLogic12 _ _ fact340 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact342 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
private theorem fact343 : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic7 _ _ fact342 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence)))
private theorem fact344 : SequentialSpace TopologyByExample.RationalSequence :=
  propLogic7 _ _ fact343 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RationalSequence)))
private theorem fact345 : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogic12 _ _ Shared01.fact179 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact346 : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact345 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence)))
private theorem fact347 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic31 _ _ _ fact344 fact346 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact348 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogic34 _ _ _ Shared01.fact184 fact347 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact349 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence)))
private theorem fact350 : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogic8 _ _ _ Shared01.fact180 fact347 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact351 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic68 _ _ fact350 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem fact352 : CompletelyRegularSpace (sp6) :=
  propLogic147 _ _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
private theorem fact353 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic121 _ _ _ _ fact352 fact28 fact351 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp6)) (h3 := h3))
private theorem fact354 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
private theorem fact355 : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact354 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact356 : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact355 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact357 : ¬(DiscreteTopology (sp6)) :=
  propLogic74 _ _ fact356 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact358 : ¬(PreconnectedSpace (sp6)) :=
  propLogic8 _ _ _ fact128 fact357 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact359 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic12 _ _ Shared01.fact208 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact360 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ _ Shared01.fact221 fact359 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact361 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem fact362 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
private theorem fact363 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact212 fact362 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
private theorem fact364 : Subsingleton Unit := inferInstance
private theorem fact365 : Finite Unit :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact366 : Countable Unit :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Unit)))
private theorem fact367 : Cardinal.mk Unit < Cardinal.continuum :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Unit)))
private theorem fact368 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogic1 _ _ fact367 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Unit)) (h1 := h1))
private theorem fact369 : SecondCountableTopology Unit :=
  propLogic7 _ _ fact365 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
private theorem fact370 : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit)))
private theorem fact371 : DiscreteTopology Unit :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem fact372 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
private theorem fact373 : TopologicalSpace.SeparableSpace Unit :=
  propLogic7 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem fact374 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
private theorem fact375 : PreirreducibleSpace Unit :=
  propLogic1 _ _ fact374 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (Unit)))
private theorem fact376 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (Unit)))
private theorem fact377 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
private theorem fact378 : FrechetUrysohnSpace Unit :=
  propLogic7 _ _ fact377 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit)))
private theorem fact379 : SequentialSpace Unit :=
  propLogic7 _ _ fact378 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Unit)))
private theorem fact380 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit)))
private theorem fact381 : TopologyByExample.CountablyTightSpace Unit :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h728 : (DiscreteTopology Unit) → (Countable Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2
      let : DiscreteTopology Unit := h1
      let : Countable Unit := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h727 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic15 (Countable Unit) (DiscreteTopology Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) fact371 fact366 h728
    exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : TopologyByExample.RadialSpace Unit := by
  first
  | infer_instance
  |
    have h729 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → (TopologyByExample.RadialSpace Unit) := by
      clear * - 
      let X : Type _ := Unit
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Unit)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Unit)
    have h726 : TopologyByExample.RadialSpace Unit := propLogic7 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (TopologyByExample.RadialSpace Unit) fact382 h729
    exact h726
private theorem fact384 : SeqCompactSpace Unit :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
private theorem fact385 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic20 _ _ fact365 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit)))
private theorem fact386 : PerfectlyNormalSpace Unit :=
  propLogic7 _ _ fact374 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
private theorem fact387 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
private theorem fact388 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Unit)))
private theorem fact389 : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Unit)))
private theorem fact390 : TopologyByExample.ScatteredSpace Unit :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact391 : ZeroDimensionalSpace Unit :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact392 : ExtremallyDisconnected Unit :=
  propLogic7 _ _ fact371 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
private theorem fact393 : TopologyByExample.FSpace Unit :=
  propLogic7 _ _ fact392 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Unit)))
private theorem fact394 : CompactSpace Unit :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Unit)))
private theorem fact395 : TopologyByExample.DyadicSpace Unit :=
  propLogic2 _ _ _ fact394 fact372 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Unit)))
private theorem fact396 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogic2 _ _ _ fact394 fact372 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Unit)))
private theorem fact397 : TopologyByExample.CorsonCompactSpace Unit :=
  propLogic1 _ _ fact396 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit)))
private theorem fact398 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem fact399 : PreconnectedSpace Unit :=
  propLogic1 _ _ fact398 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact400 : T2Space Unit :=
  propLogic7 _ _ fact372 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Unit)))
-- 0011011011111100000000000000: sum(sum(cantor-set, rational-sequence-compactification), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(Countable (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (Cardinal.mk (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (TopologicalSpace.SeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (∀ S : Set (Set (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (FrechetUrysohnSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SequentialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.CountablyTightSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.RadialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SeqCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PerfectlyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(CompletelyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ExtremallyDisconnected (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), @OrderTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) := ⟨fact0, fact6, fact13, fact17, fact21, fact25, fact30, fact32, fact37, fact41, fact47, fact52, fact56, fact57, fact63, fact68, fact72, fact75, fact78, fact79, fact80, fact81, fact82, fact86, fact93, fact96, fact99, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) = (fun i ↦ (16236 : Nat).testBit i.val) :=
  Core.mk_realises 16236 (dec_false fact0) (dec_false fact6) (dec_true fact13) (dec_true fact17) (dec_false fact21) (dec_true fact25) (dec_true fact30) (dec_false fact32) (dec_true fact37) (dec_true fact41) (dec_true fact47) (dec_true fact52) (dec_true fact56) (dec_true fact57) (dec_false fact63) (dec_false fact68) (dec_false fact72) (dec_false fact75) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact86) (dec_false fact93) (dec_false fact96) (dec_false fact99) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16236 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), inferInstance, ⟨fact101, fact104⟩, realises12⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact107, fact111, fact12, fact16, fact20, fact24, fact29, fact31, fact36, fact40, fact46, fact51, fact55, fact113, fact62, fact67, fact71, fact74, fact77, fact115, fact118, fact121, fact124, fact126, fact92, fact95, fact98, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact107) (dec_false fact111) (dec_true fact12) (dec_true fact16) (dec_false fact20) (dec_true fact24) (dec_true fact29) (dec_false fact31) (dec_true fact36) (dec_true fact40) (dec_true fact46) (dec_true fact51) (dec_true fact55) (dec_true fact113) (dec_false fact62) (dec_false fact67) (dec_false fact71) (dec_false fact74) (dec_false fact77) (dec_false fact115) (dec_true fact118) (dec_false fact121) (dec_false fact124) (dec_false fact126) (dec_false fact92) (dec_false fact95) (dec_false fact98) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact85, fact103⟩, realises41⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact133, fact135, fact136, fact137, fact138, fact134, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false fact133) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_false fact134) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact161, fact162⟩, realises49⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact163, fact168, fact172, fact178, fact182, fact183, fact185, fact187, fact190, fact193, fact200, fact201, fact167, fact202, fact203, fact204, fact206, fact207, fact209, fact210, fact214, fact215, fact216, fact218, fact222, fact224, fact226, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact163) (dec_false fact168) (dec_false fact172) (dec_true fact178) (dec_false fact182) (dec_true fact183) (dec_true fact185) (dec_false fact187) (dec_false fact190) (dec_false fact193) (dec_false fact200) (dec_false fact201) (dec_false fact167) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_false fact206) (dec_false fact207) (dec_false fact209) (dec_false fact210) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact222) (dec_false fact224) (dec_false fact226) (dec_false fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact165, fact230⟩, realises52⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact231, fact234, fact236, fact240, fact241, fact233, fact243, fact244, fact245, fact247, fact251, fact252, fact254, fact255, fact257, fact258, fact259, fact260, fact261, fact263, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact231) (dec_false fact234) (dec_true fact236) (dec_true fact240) (dec_false fact241) (dec_false fact233) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact247) (dec_false fact251) (dec_false fact252) (dec_true fact254) (dec_true fact255) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact263) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact273, fact274⟩, realises60⟩
-- 0000000011111100000110000000: sum(fort-two-to-c, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact275, fact277, fact278, fact279, fact280, fact276, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  Core.mk_realises 1588992 (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact276) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact306, fact307⟩, realises67⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact308, fact310, fact311, fact312, fact313, fact309, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false fact308) (dec_false fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_false fact309) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact338, fact339⟩, realises68⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨fact341, fact90, fact11, fact15, fact19, fact23, fact28, fact18, fact35, fact39, fact45, fact50, fact54, fact349, fact61, fact66, fact70, fact73, fact76, fact87, fact117, fact351, fact353, fact125, fact91, fact94, fact97, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false fact341) (dec_false fact90) (dec_true fact11) (dec_true fact15) (dec_false fact19) (dec_true fact23) (dec_true fact28) (dec_false fact18) (dec_true fact35) (dec_true fact39) (dec_true fact45) (dec_true fact50) (dec_true fact54) (dec_true fact349) (dec_false fact61) (dec_false fact66) (dec_false fact70) (dec_false fact73) (dec_false fact76) (dec_true fact87) (dec_true fact117) (dec_false fact351) (dec_false fact353) (dec_false fact125) (dec_false fact91) (dec_false fact94) (dec_false fact97) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨fact84, fact60⟩, realises69⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨Shared01.fact197, Shared01.fact196, Shared01.fact191, Shared01.fact199, Shared01.fact218, Shared01.fact214, Shared01.fact201, Shared01.fact207, Shared01.fact210, Shared01.fact220, Shared01.fact202, Shared01.fact209, Shared01.fact208, Shared01.fact212, Shared01.fact198, Shared01.fact217, Shared01.fact213, Shared01.fact193, Shared01.fact215, Shared01.fact219, Shared01.fact221, Shared01.fact206, Shared01.fact194, Shared01.fact216, Shared01.fact204, Shared01.fact205, Shared01.fact200, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false Shared01.fact197) (dec_false Shared01.fact196) (dec_false Shared01.fact191) (dec_true Shared01.fact199) (dec_false Shared01.fact218) (dec_false Shared01.fact214) (dec_false Shared01.fact201) (dec_false Shared01.fact207) (dec_false Shared01.fact210) (dec_false Shared01.fact220) (dec_false Shared01.fact202) (dec_false Shared01.fact209) (dec_false Shared01.fact208) (dec_false Shared01.fact212) (dec_true Shared01.fact198) (dec_false Shared01.fact217) (dec_false Shared01.fact213) (dec_false Shared01.fact193) (dec_false Shared01.fact215) (dec_false Shared01.fact219) (dec_true Shared01.fact221) (dec_false Shared01.fact206) (dec_true Shared01.fact194) (dec_false Shared01.fact216) (dec_false Shared01.fact204) (dec_false Shared01.fact205) (dec_false Shared01.fact200) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨Shared01.fact192, Shared01.fact195⟩, realises75⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact197, fact196, fact171, fact177, fact181, fact173, fact184, fact186, fact189, fact192, fact199, fact188, fact166, fact220, fact198, fact180, fact205, fact179, fact208, fact361, fact213, fact194, fact195, fact217, fact221, fact223, fact225, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact197) (dec_false fact196) (dec_false fact171) (dec_true fact177) (dec_false fact181) (dec_true fact173) (dec_true fact184) (dec_false fact186) (dec_false fact189) (dec_false fact192) (dec_false fact199) (dec_false fact188) (dec_false fact166) (dec_false fact220) (dec_true fact198) (dec_false fact180) (dec_false fact205) (dec_false fact179) (dec_false fact208) (dec_false fact361) (dec_true fact213) (dec_true fact194) (dec_true fact195) (dec_false fact217) (dec_false fact221) (dec_false fact223) (dec_false fact225) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact164, fact174⟩, realises79⟩
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨fact365, fact366, fact368, fact370, fact372, fact373, fact376, fact377, fact378, fact379, fact381, fact383, fact384, fact385, fact388, fact386, fact389, fact387, fact380, fact390, fact391, fact392, fact393, fact382, fact395, fact396, fact397, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true fact365) (dec_true fact366) (dec_true fact368) (dec_true fact370) (dec_true fact372) (dec_true fact373) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_true fact381) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_false fact388) (dec_true fact386) (dec_true fact389) (dec_true fact387) (dec_true fact380) (dec_true fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_true fact382) (dec_true fact395) (dec_true fact396) (dec_true fact397) (dec_true fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨fact394, fact400⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
