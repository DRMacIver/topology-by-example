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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
private noncomputable abbrev sp0 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp2 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp3 := (TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp4 := ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp6 := OnePoint TopologyByExample.RationalSequence
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (Ultrafilter ℕ)
private theorem fact0 : ¬(Finite (sp4)) :=
  propLogic63 _ _ _ Shared03.fact51 («conditional_rule.sum-finite» (X := (sp5)) (Y := (Circle)))
private theorem fact1 : ¬(Countable (sp4)) :=
  propLogic63 _ _ _ Shared03.fact54 («conditional_rule.sum-countable» (X := (sp5)) (Y := (Circle)))
private theorem fact2 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact3 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact2 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact4 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
private theorem fact5 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic140 _ _ fact5 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact7 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic93 _ _ _ fact3 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact8 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic67 _ _ _ fact7 Shared03.fact42 («conditional_rule.sum-cardinality-at-most-c» (X := (sp5)) (Y := (Circle)))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact138 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact10 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic141 _ _ _ _ Shared01.fact212 Shared01.fact211 Shared01.fact218 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact11 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic93 _ _ _ fact9 fact10 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact12 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic67 _ _ _ fact11 Shared03.fact78 («conditional_rule.sum-weight-at-most-c» (X := (sp5)) (Y := (Circle)))
private theorem fact13 : ¬(FirstCountableTopology (sp6)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
private theorem fact14 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp6)))
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic97 _ _ _ fact14 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic65 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (sp5)) (Y := (Circle)))
private theorem fact17 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact133 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact18 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic140 _ _ Shared01.fact209 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
private theorem fact19 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic93 _ _ _ fact17 fact18 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact20 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic67 _ _ _ fact19 Shared03.fact74 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Circle)))
private theorem fact21 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
private theorem fact22 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ Shared01.fact209 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact23 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic140 _ _ fact22 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact24 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic93 _ _ _ fact21 fact23 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact25 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic67 _ _ _ fact24 Shared03.fact56 («conditional_rule.sum-countable-chain-condition» (X := (sp5)) (Y := (Circle)))
private theorem fact26 : ¬(FirstCountableTopology (sp5)) :=
  propLogic97 _ _ _ fact13 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact27 : ¬(FirstCountableTopology (sp4)) :=
  propLogic65 _ _ _ fact26 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (Circle)))
private theorem fact28 : FirstCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact131 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact29 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact30 : FrechetUrysohnSpace (sp6) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem fact31 : FrechetUrysohnSpace (sp5) :=
  propLogic93 _ _ _ fact29 fact30 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact32 : FrechetUrysohnSpace (sp4) :=
  propLogic67 _ _ _ fact31 Shared03.fact68 («conditional_rule.sum-frechet-urysohn» (X := (sp5)) (Y := (Circle)))
private theorem fact33 : SequentialSpace (ℕ → Bool) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact34 : SequentialSpace (sp6) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)))
private theorem fact35 : SequentialSpace (sp5) :=
  propLogic93 _ _ _ fact33 fact34 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact36 : SequentialSpace (sp4) :=
  propLogic67 _ _ _ fact35 Shared03.fact75 («conditional_rule.sum-sequential» (X := (sp5)) (Y := (Circle)))
private theorem fact37 : SecondCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact130 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact38 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact39 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact40 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp6)))
private theorem fact41 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic93 _ _ _ fact39 fact40 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact42 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic67 _ _ _ fact41 Shared03.fact61 («conditional_rule.sum-countable-tightness» (X := (sp5)) (Y := (Circle)))
private theorem fact43 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact44 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h82 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h81 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic1 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact43 h82
    exact h81
private theorem fact45 : TopologyByExample.RadialSpace (sp6) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact46 : TopologyByExample.RadialSpace (sp5) :=
  propLogic93 _ _ _ fact44 fact45 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact47 : TopologyByExample.RadialSpace (sp4) :=
  propLogic67 _ _ _ fact46 Shared03.fact72 («conditional_rule.sum-radial» (X := (sp5)) (Y := (Circle)))
private theorem fact48 : SeqCompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact134 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact49 : SeqCompactSpace (sp6) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem fact50 : SeqCompactSpace (sp5) :=
  propLogic93 _ _ _ fact48 fact49 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact51 : SeqCompactSpace (sp4) :=
  propLogic67 _ _ _ fact50 Shared03.fact76 («conditional_rule.sum-sequentially-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact52 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic69 _ _ _ Shared03.fact66 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp5)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h99 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h98 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact43 h99
    exact h98
private theorem fact54 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 _ _ fact53 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact55 : T2Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact211 Shared01.fact212 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem fact56 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic2 _ _ _ fact55 fact49 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact57 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic100 _ _ _ fact54 fact56 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact58 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic70 _ _ _ fact57 Shared03.fact48 («conditional_rule.sum-contains-beta-nat» (X := (sp5)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic51 _ _ _ Shared01.fact209 Shared01.fact208 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact60 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact61 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic71 _ _ fact60 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact62 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic97 _ _ _ fact61 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact63 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic65 _ _ _ fact62 («conditional_rule.sum-perfectly-normal» (X := (sp5)) (Y := (Circle)))
private theorem fact64 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact65 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic71 _ _ fact64 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact66 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic97 _ _ _ fact65 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact67 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic65 _ _ _ fact66 («conditional_rule.sum-hereditarily-paracompact» (X := (sp5)) (Y := (Circle)))
private theorem fact68 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic71 _ _ Shared01.fact210 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact69 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic97 _ _ _ fact68 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact70 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic65 _ _ _ fact69 («conditional_rule.sum-completely-normal» (X := (sp5)) (Y := (Circle)))
private theorem fact71 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem fact72 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic97 _ _ _ fact71 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact73 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic65 _ _ _ fact72 («conditional_rule.sum-hereditarily-separable» (X := (sp5)) (Y := (Circle)))
private theorem fact74 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact73 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Circle)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact79 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Circle)))
private theorem fact76 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic63 _ _ _ Shared03.fact65 («conditional_rule.sum-extremally-disconnected» (X := (sp5)) (Y := (Circle)))
private theorem fact77 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic63 _ _ _ Shared03.fact67 («conditional_rule.sum-f-space» (X := (sp5)) (Y := (Circle)))
private theorem fact78 : CompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact115 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact79 : CompactSpace (sp6) :=
  propLogic94 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact80 : CompactSpace (sp5) :=
  propLogic93 _ _ _ fact78 fact79 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact81 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic72 _ _ _ _ _ fact80 Shared03.fact38 Shared03.fact70 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact82 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic140 _ _ Shared01.fact214 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem fact83 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic40 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact84 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact85 : ¬(Countable (sp6)) :=
  propLogic143 _ _ fact84 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem fact86 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic8 _ _ _ fact82 fact85 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (sp6)))
private theorem fact87 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic97 _ _ _ fact86 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact88 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic65 _ _ _ fact87 («conditional_rule.sum-dyadic» (X := (sp5)) (Y := (Circle)))
private theorem fact89 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic5 _ _ _ fact23 fact14 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp6)) (h2 := h2))
private theorem fact90 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact89 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact91 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic65 _ _ _ fact90 («conditional_rule.sum-eberlein-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact92 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic19 _ _ _ fact18 fact14 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp6)))
private theorem fact93 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact92 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact94 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic65 _ _ _ fact93 («conditional_rule.sum-corson-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact95 : ¬(PreconnectedSpace (sp4)) :=
  have h179 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h179
  have _h178 : Nonempty (sp5) := inferInstance
  have _h180 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Circle)))
private theorem fact96 : CompactSpace (sp4) :=
  propLogic67 _ _ _ fact80 Shared03.fact38 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact97 : T2Space (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact135 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact98 : T2Space (sp5) :=
  propLogic93 _ _ _ fact97 fact55 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact99 : T2Space (sp4) :=
  propLogic67 _ _ _ fact98 Shared03.fact40 («conditional_rule.sum-t2» (X := (sp5)) (Y := (Circle)))
private theorem fact100 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact101 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact102 : ¬(Finite (sp5)) :=
  propLogic92 _ _ _ fact101 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact103 : ¬(Countable (sp5)) :=
  propLogic92 _ _ _ fact100 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact104 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic7 _ _ _ fact48 fact101 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact105 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic99 _ _ _ fact104 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact106 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic85 _ _ Shared02.fact119 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact107 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic92 _ _ _ fact106 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact108 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact117 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact109 : ZeroDimensionalSpace (sp6) :=
  propLogic102 _ _ _ Shared01.fact219 Shared01.fact212 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact110 : ZeroDimensionalSpace (sp5) :=
  propLogic93 _ _ _ fact108 fact109 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact111 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic23 _ _ _ fact48 fact101 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact112 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic19 _ _ _ fact97 fact111 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact113 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic92 _ _ _ fact112 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact114 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact118 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact115 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic24 _ _ _ _ fact114 fact97 fact104 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact116 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic92 _ _ _ fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h224 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h223 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) fact68 h224
  exact h223
private theorem fact118 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact78 fact79 fact117 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact119 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact137 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact120 : T1Space (sp6) :=
  propLogic140 _ _ Shared01.fact215 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem fact121 : TotallyDisconnectedSpace (sp6) :=
  propLogic27 _ _ _ fact82 fact120 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp6)))
private theorem fact122 : TotallyDisconnectedSpace (sp5) :=
  propLogic93 _ _ _ fact119 fact121 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact123 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic85 _ _ Shared02.fact119 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact124 : ¬(DiscreteTopology (sp5)) :=
  propLogic92 _ _ _ fact123 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact125 : ¬(PreconnectedSpace (sp5)) :=
  propLogic19 _ _ _ fact122 fact124 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact126 : ¬(Finite (sp7)) :=
  propLogic92 _ _ _ fact101 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact127 : ¬(Countable (sp7)) :=
  propLogic92 _ _ _ fact100 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact128 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem fact129 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact130 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic38 _ _ _ fact128 fact129 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem fact131 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic97 _ _ _ fact130 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact132 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
private theorem fact133 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem fact134 : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem fact135 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem fact136 : RegularSpace (Ultrafilter ℕ) :=
  propLogic13 _ _ _ fact133 fact135 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem fact137 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic16 _ _ _ fact132 fact136 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact138 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic93 _ _ _ fact9 fact137 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact139 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
private theorem fact140 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact141 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact140 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic97 _ _ _ fact141 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact143 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic93 _ _ _ fact17 fact132 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact144 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)))
private theorem fact145 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic93 _ _ _ fact21 fact144 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact146 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic25 _ _ _ _ fact134 fact133 fact130 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
private theorem fact147 : ¬(FirstCountableTopology (sp7)) :=
  propLogic97 _ _ _ fact146 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact148 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem fact149 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic41 _ _ _ _ fact134 fact133 fact148 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact150 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)))
private theorem fact151 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic97 _ _ _ fact150 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact152 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem fact153 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ fact152 fact148 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact154 : ¬(SequentialSpace (sp7)) :=
  propLogic97 _ _ _ fact153 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact155 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem fact156 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem fact157 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem fact158 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
private theorem fact159 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic39 _ _ _ _ _ fact156 fact134 fact133 fact158 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem fact160 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic40 _ _ fact159 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact161 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic97 _ _ _ fact160 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact162 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic97 _ _ _ fact149 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact163 : ¬(SeqCompactSpace (sp7)) :=
  propLogic97 _ _ _ fact148 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact164 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic99 _ _ _ fact104 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact165 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic123 _ _ _ fact159 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact166 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic97 _ _ _ fact140 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact167 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact133 fact139 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact168 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic97 _ _ _ fact167 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact169 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic97 _ _ _ fact139 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact170 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact171 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic97 _ _ _ fact170 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact172 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic92 _ _ _ fact106 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact173 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic27 _ _ _ fact155 fact133 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
private theorem fact174 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
private theorem fact175 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic37 _ _ _ _ fact133 fact174 fact135 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
private theorem fact176 : ZeroDimensionalSpace (sp7) :=
  propLogic93 _ _ _ fact108 fact175 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact177 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic92 _ _ _ fact112 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact178 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic92 _ _ _ fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h332 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h331 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) fact139 h332
  exact h331
private theorem fact180 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact78 fact134 fact179 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact181 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic33 _ _ _ fact155 fact133 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem fact182 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic32 _ _ fact181 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)))
private theorem fact183 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic36 _ _ _ fact158 fact182 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact184 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic97 _ _ _ fact183 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact185 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ fact144 fact141 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact186 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic97 _ _ _ fact185 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact187 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic19 _ _ _ fact132 fact141 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)))
private theorem fact188 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic97 _ _ _ fact187 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact189 : TotallyDisconnectedSpace (sp7) :=
  propLogic93 _ _ _ fact119 fact174 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact190 : ¬(DiscreteTopology (sp7)) :=
  propLogic92 _ _ _ fact123 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact191 : ¬(PreconnectedSpace (sp7)) :=
  propLogic19 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7)))
private theorem fact192 : CompactSpace (sp7) :=
  propLogic93 _ _ _ fact78 fact134 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact193 : T2Space (sp7) :=
  propLogic93 _ _ _ fact97 fact133 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact194 : ¬(Finite (sp3)) :=
  propLogic92 _ _ _ Shared03.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact195 : ¬(Countable (sp3)) :=
  propLogic92 _ _ _ Shared03.fact165 («conditional_rule.sum-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact196 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact197 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic93 _ _ _ Shared03.fact150 fact196 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact198 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic94 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact199 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic95 _ _ _ Shared01.fact192 Shared01.fact206 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact200 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ _ fact198 fact199 fact196 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3))
private theorem fact201 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic93 _ _ _ Shared03.fact182 fact200 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact158 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact203 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic143 _ _ Shared01.fact188 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact204 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic97 _ _ _ fact203 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact205 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic143 _ _ Shared01.fact187 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact206 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ fact205 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact207 : ¬(FirstCountableTopology (sp3)) :=
  propLogic92 _ _ _ Shared03.fact174 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact208 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact162 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact209 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact210 : ¬(SequentialSpace (sp3)) :=
  propLogic97 _ _ _ fact209 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact211 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
private theorem fact212 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic96 _ _ _ Shared01.fact204 Shared01.fact200 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h394 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h391 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic44 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact211 fact212 h394
  exact h391
private theorem fact214 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic97 _ _ _ fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact215 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact181 («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact216 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic98 _ _ Shared01.fact197 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact217 : SeqCompactSpace (sp3) :=
  propLogic93 _ _ _ Shared03.fact175 fact216 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact218 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic99 _ _ _ Shared03.fact176 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact219 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ fact196 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact220 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic100 _ _ _ Shared03.fact161 fact219 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact221 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact180 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact222 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact177 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact223 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact152 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact224 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact164 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact225 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic140 _ _ Shared01.fact203 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact226 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic93 _ _ _ Shared03.fact153 fact225 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact227 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic102 _ _ _ Shared01.fact207 Shared01.fact206 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact228 : ZeroDimensionalSpace (sp3) :=
  propLogic93 _ _ _ Shared03.fact183 fact227 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact229 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic92 _ _ _ Shared03.fact173 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact230 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact172 («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact231 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic103 _ _ _ _ _ Shared03.fact151 fact198 Shared03.fact178 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact232 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact157 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact233 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact170 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact234 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact163 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact235 : ¬(PreconnectedSpace (sp3)) :=
  have _h437 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  have _h438 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact236 : CompactSpace (sp3) :=
  propLogic93 _ _ _ Shared03.fact151 fact198 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact237 : T2Space (sp3) :=
  propLogic93 _ _ _ Shared03.fact154 fact199 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact238 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic143 _ _ Shared01.fact194 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact239 : ¬(Finite (sp0)) :=
  propLogic77 _ _ _ fact238 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact240 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic143 _ _ Shared01.fact189 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact241 : ¬(Countable (sp0)) :=
  propLogic77 _ _ _ fact240 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact242 : Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic177 _ _ Shared03.fact114 Shared03.fact114 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact243 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic188 _ _ _ fact196 fact242 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact244 : TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact149 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact245 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic188 _ _ _ fact200 fact244 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact246 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ Shared01.fact202 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact247 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact248 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic77 _ _ _ fact247 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact249 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic77 _ _ _ fact203 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact250 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic77 _ _ _ fact205 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact251 : ¬(FirstCountableTopology (sp0)) :=
  propLogic77 _ _ _ fact212 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact252 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact253 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic77 _ _ _ fact252 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact254 : ¬(SequentialSpace (sp0)) :=
  propLogic77 _ _ _ fact209 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact255 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic77 _ _ _ fact213 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h482 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * - 
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h481 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic1 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) fact211 h482
    exact h481
private theorem fact257 : TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact124 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact258 : FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact259 : TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact260 : TopologyByExample.RadialSpace (sp0) :=
  propLogic188 _ _ _ fact256 fact259 («conditional_rule.sum-radial» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact261 : SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact121 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact262 : SeqCompactSpace (sp0) :=
  propLogic188 _ _ _ fact216 fact261 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact263 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ Shared01.fact198 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact264 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic84 _ _ _ fact263 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact265 : T2Space ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact120 Shared03.fact120 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact266 : ¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic2 _ _ _ fact265 fact261 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact267 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic189 _ _ _ fact219 fact266 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact268 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic77 _ _ _ fact246 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact269 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ Shared01.fact201 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact270 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic77 _ _ _ fact269 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact271 : ¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic180 _ _ _ _ _ Shared03.fact116 Shared03.fact147 Shared03.fact136 Shared03.fact144 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact272 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic79 _ _ _ fact271 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact273 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic143 _ _ Shared01.fact199 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact274 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic77 _ _ _ fact273 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact275 : TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact146 Shared03.fact146 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact276 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic188 _ _ _ fact225 fact275 («conditional_rule.sum-scattered» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact277 : ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact118 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact278 : ZeroDimensionalSpace (sp0) :=
  propLogic188 _ _ _ fact227 fact277 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact279 : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic71 _ _ Shared01.fact196 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem fact280 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic77 _ _ _ fact279 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact281 : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic152 _ _ _ _ Shared01.fact192 Shared01.fact206 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact282 : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ _ _ fact281 fact199 fact263 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact283 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic77 _ _ _ fact282 («conditional_rule.sum-f-space» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact284 : CompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic177 _ _ Shared03.fact116 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact285 : ¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h540 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h541 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic182 _ _ _ Shared03.fact116 Shared03.fact143 («conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact286 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic106 _ _ _ _ _ fact198 fact284 fact285 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact287 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact288 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic77 _ _ _ fact287 («conditional_rule.sum-dyadic» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact289 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact290 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact291 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic77 _ _ _ fact290 («conditional_rule.sum-eberlein-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact292 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic77 _ _ _ fact289 («conditional_rule.sum-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact293 : ¬(PreconnectedSpace (sp0)) :=
  have _h557 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  have h559 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h559
  have h560 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h560
  have _h558 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact294 : CompactSpace (sp0) :=
  propLogic188 _ _ _ fact198 fact284 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact295 : T2Space (sp0) :=
  propLogic188 _ _ _ fact199 fact265 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact296 : ¬(Finite (sp1)) :=
  propLogic92 _ _ _ Shared00.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact297 : ¬(Countable (sp1)) :=
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact298 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared00.fact68 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact299 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic92 _ _ _ Shared00.fact67 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact300 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact301 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact81 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact302 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact303 : ¬(FirstCountableTopology (sp1)) :=
  propLogic92 _ _ _ Shared00.fact94 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact304 : FrechetUrysohnSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact79 fact30 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact305 : SequentialSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact85 fact34 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact306 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact86 fact40 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact307 : TopologyByExample.RadialSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact80 fact45 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact308 : SeqCompactSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact83 fact49 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact309 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic99 _ _ _ Shared00.fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact310 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic100 _ _ _ Shared00.fact78 fact56 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact311 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact98 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact312 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic97 _ _ _ fact65 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact313 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic97 _ _ _ fact68 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact314 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact95 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact315 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact72 fact82 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact316 : ZeroDimensionalSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact73 fact109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact317 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic92 _ _ _ Shared00.fact91 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact318 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact93 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact319 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic103 _ _ _ _ _ Shared00.fact65 fact79 Shared00.fact96 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact320 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact88 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact321 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic97 _ _ _ fact89 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact322 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic97 _ _ _ fact92 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact323 : TotallyDisconnectedSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact100 fact121 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact324 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ _ Shared00.fact65 Shared00.fact89 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact325 : ¬(DiscreteTopology (sp1)) :=
  propLogic92 _ _ _ fact324 («conditional_rule.sum-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact326 : ¬(PreconnectedSpace (sp1)) :=
  propLogic19 _ _ _ fact323 fact325 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact327 : CompactSpace (sp1) :=
  propLogic93 _ _ _ Shared00.fact65 fact79 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact328 : T2Space (sp1) :=
  propLogic93 _ _ _ Shared00.fact66 fact55 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact329 : ¬(Finite (sp2)) :=
  propLogic65 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact330 : ¬(Countable (sp2)) :=
  propLogic65 _ _ _ Shared03.fact125 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact331 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic67 _ _ _ Shared03.fact114 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact332 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic67 _ _ _ Shared03.fact149 fact10 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact333 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact127 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact334 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact141 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact335 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ Shared03.fact128 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact336 : ¬(FirstCountableTopology (sp2)) :=
  propLogic65 _ _ _ Shared03.fact126 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact337 : FrechetUrysohnSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact130 fact30 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact338 : SequentialSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact131 fact34 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact339 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact132 fact40 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact340 : TopologyByExample.RadialSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact145 fact45 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact341 : SeqCompactSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact121 fact49 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact342 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic74 _ _ _ Shared03.fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact343 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic70 _ _ _ Shared03.fact122 fact56 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact344 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact144 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact345 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic63 _ _ _ fact65 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact346 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic63 _ _ _ fact68 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact347 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact142 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact348 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact146 fact82 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact349 : ZeroDimensionalSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact118 fact109 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact350 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic65 _ _ _ Shared03.fact138 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact351 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact140 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact352 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ Shared03.fact116 fact79 Shared03.fact143 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact353 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic65 _ _ _ Shared03.fact135 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact354 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact89 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact355 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact92 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact356 : TotallyDisconnectedSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact148 fact121 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact357 : ¬(DiscreteTopology (sp2)) :=
  propLogic65 _ _ _ Shared03.fact134 («conditional_rule.sum-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact358 : ¬(PreconnectedSpace (sp2)) :=
  propLogic19 _ _ _ fact356 fact357 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact359 : CompactSpace (sp2) :=
  propLogic67 _ _ _ Shared03.fact116 fact79 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact360 : T2Space (sp2) :=
  propLogic67 _ _ _ Shared03.fact120 fact55 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact361 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
private theorem fact362 : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact363 : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact364 : ¬(Finite TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact365 : ¬(Finite (sp6)) :=
  propLogic143 _ _ fact364 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.RationalSequence)))
private theorem fact366 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
private theorem fact367 : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence)))
private theorem fact368 : SequentialSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RationalSequence)))
private theorem fact369 : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogic4 _ _ Shared01.fact210 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact370 : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence)))
private theorem fact371 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic15 _ _ _ fact368 fact370 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact372 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogic29 _ _ _ Shared01.fact215 fact371 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact373 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence)))
private theorem fact374 : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogic19 _ _ _ Shared01.fact211 fact371 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact375 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic71 _ _ fact374 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem fact376 : CompletelyRegularSpace (sp6) :=
  propLogic152 _ _ _ _ Shared01.fact211 Shared01.fact212 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
private theorem fact377 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic126 _ _ _ _ fact376 fact23 fact375 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp6)) (h3 := h3))
private theorem fact378 : ¬(DiscreteTopology (sp6)) :=
  propLogic80 _ _ fact363 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact379 : ¬(PreconnectedSpace (sp6)) :=
  propLogic19 _ _ _ fact121 fact378 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact380 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ Shared00.fact195 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact381 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic19 _ _ _ Shared00.fact208 fact380 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact382 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem fact383 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
private theorem fact384 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic19 _ _ _ fact174 fact383 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
private theorem fact385 : Subsingleton Unit := inferInstance
private theorem fact386 : Finite Unit :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact387 : Countable Unit :=
  propLogic0 _ _ fact386 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Unit)))
private theorem fact388 : Cardinal.mk Unit < Cardinal.continuum :=
  propLogic0 _ _ fact387 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Unit)))
private theorem fact389 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogic0 _ _ fact388 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Unit)) (h1 := h1))
private theorem fact390 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
private theorem fact391 : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit)))
private theorem fact392 : DiscreteTopology Unit :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem fact393 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
private theorem fact394 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem fact395 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
private theorem fact396 : PreirreducibleSpace Unit :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (Unit)))
private theorem fact397 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (Unit)))
private theorem fact398 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
private theorem fact399 : FrechetUrysohnSpace Unit :=
  propLogic1 _ _ fact398 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit)))
private theorem fact400 : SequentialSpace Unit :=
  propLogic1 _ _ fact399 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Unit)))
private theorem fact401 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogic0 _ _ fact390 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit)))
private theorem fact402 : TopologyByExample.CountablyTightSpace Unit :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Unit)))
private theorem fact403 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem fact404 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem fact405 : CompactSpace Unit :=
  propLogic144 _ _ _ fact403 fact404 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact406 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h776 : (CompactSpace Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2
      let : CompactSpace Unit := h1
      let : TopologyByExample.EmbeddableInRealLine Unit := h2
      exact («conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h773 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic27 (CompactSpace Unit) (TopologyByExample.EmbeddableInRealLine Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) fact405 fact404 h776
    exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact407 : TopologyByExample.RadialSpace Unit := by
  first
  | infer_instance
  |
    have h777 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → (TopologyByExample.RadialSpace Unit) := by
      clear * - 
      let X : Type _ := Unit
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Unit)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Unit)
    have h772 : TopologyByExample.RadialSpace Unit := propLogic1 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (TopologyByExample.RadialSpace Unit) fact406 h777
    exact h772
private theorem fact408 : SeqCompactSpace Unit :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
private theorem fact409 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic40 _ _ fact386 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit)))
private theorem fact410 : PerfectlyNormalSpace Unit :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
private theorem fact411 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact410 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
private theorem fact412 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic14 _ _ fact411 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Unit)))
private theorem fact413 : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Unit)))
private theorem fact414 : TopologyByExample.ScatteredSpace Unit :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact415 : ZeroDimensionalSpace Unit :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact416 : ExtremallyDisconnected Unit :=
  propLogic1 _ _ fact392 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
private theorem fact417 : TopologyByExample.FSpace Unit :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Unit)))
private theorem fact418 : TopologyByExample.DyadicSpace Unit :=
  propLogic33 _ _ _ fact405 fact393 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Unit)))
private theorem fact419 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogic33 _ _ _ fact405 fact393 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Unit)))
private theorem fact420 : TopologyByExample.CorsonCompactSpace Unit :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit)))
private theorem fact421 : PreconnectedSpace Unit :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact422 : T2Space Unit :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Unit)))
-- 0011011011111100000000000000: sum(sum(cantor-set, rational-sequence-compactification), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(Countable (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (Cardinal.mk (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (TopologicalSpace.SeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (∀ S : Set (Set (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (FrechetUrysohnSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SequentialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.CountablyTightSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.RadialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SeqCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PerfectlyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(CompletelyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ExtremallyDisconnected (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), @OrderTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) := ⟨fact0, fact1, fact8, fact12, fact16, fact20, fact25, fact27, fact32, fact36, fact42, fact47, fact51, fact52, fact58, fact63, fact67, fact70, fact73, fact74, fact75, fact76, fact77, fact81, fact88, fact91, fact94, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) = (fun i ↦ (16236 : Nat).testBit i.val) :=
  Core.mk_realises 16236 (dec_false fact0) (dec_false fact1) (dec_true fact8) (dec_true fact12) (dec_false fact16) (dec_true fact20) (dec_true fact25) (dec_false fact27) (dec_true fact32) (dec_true fact36) (dec_true fact42) (dec_true fact47) (dec_true fact51) (dec_true fact52) (dec_false fact58) (dec_false fact63) (dec_false fact67) (dec_false fact70) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact81) (dec_false fact88) (dec_false fact91) (dec_false fact94) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16236 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), inferInstance, ⟨fact96, fact99⟩, realises12⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact102, fact103, fact7, fact11, fact15, fact19, fact24, fact26, fact31, fact35, fact41, fact46, fact50, fact105, fact57, fact62, fact66, fact69, fact72, fact107, fact110, fact113, fact116, fact118, fact87, fact90, fact93, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact102) (dec_false fact103) (dec_true fact7) (dec_true fact11) (dec_false fact15) (dec_true fact19) (dec_true fact24) (dec_false fact26) (dec_true fact31) (dec_true fact35) (dec_true fact41) (dec_true fact46) (dec_true fact50) (dec_true fact105) (dec_false fact57) (dec_false fact62) (dec_false fact66) (dec_false fact69) (dec_false fact72) (dec_false fact107) (dec_true fact110) (dec_false fact113) (dec_false fact116) (dec_false fact118) (dec_false fact87) (dec_false fact90) (dec_false fact93) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact80, fact98⟩, realises41⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact126, fact127, fact131, fact138, fact142, fact143, fact145, fact147, fact151, fact154, fact161, fact162, fact163, fact164, fact165, fact166, fact168, fact169, fact171, fact172, fact176, fact177, fact178, fact180, fact184, fact186, fact188, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact126) (dec_false fact127) (dec_false fact131) (dec_true fact138) (dec_false fact142) (dec_true fact143) (dec_true fact145) (dec_false fact147) (dec_false fact151) (dec_false fact154) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact168) (dec_false fact169) (dec_false fact171) (dec_false fact172) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact180) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact192, fact193⟩, realises52⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact194, fact195, fact197, fact201, fact202, fact204, fact206, fact207, fact208, fact210, fact214, fact215, fact217, fact218, fact220, fact221, fact222, fact223, fact224, fact226, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact194) (dec_false fact195) (dec_true fact197) (dec_true fact201) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact210) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_true fact218) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact226) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact236, fact237⟩, realises61⟩
-- 0011000000011100000110000000: sum(omega-one-plus-one, product(fort-uncountable, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact239, fact241, fact243, fact245, fact248, fact249, fact250, fact251, fact253, fact254, fact255, fact260, fact262, fact264, fact267, fact268, fact270, fact272, fact274, fact276, fact278, fact280, fact283, fact286, fact288, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  Core.mk_realises 1587212 (dec_false fact239) (dec_false fact241) (dec_true fact243) (dec_true fact245) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact260) (dec_true fact262) (dec_true fact264) (dec_false fact267) (dec_false fact268) (dec_false fact270) (dec_false fact272) (dec_false fact274) (dec_true fact276) (dec_true fact278) (dec_false fact280) (dec_false fact283) (dec_false fact286) (dec_false fact288) (dec_false fact291) (dec_false fact292) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact294, fact295⟩, realises67⟩
-- 0000000011111100000110000000: sum(fort-two-to-c, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  Core.mk_realises 1588992 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact327, fact328⟩, realises68⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact359, fact360⟩, realises69⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨fact365, fact85, fact6, fact10, fact14, fact18, fact23, fact13, fact30, fact34, fact40, fact45, fact49, fact373, fact56, fact61, fact65, fact68, fact71, fact82, fact109, fact375, fact377, fact117, fact86, fact89, fact92, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false fact365) (dec_false fact85) (dec_true fact6) (dec_true fact10) (dec_false fact14) (dec_true fact18) (dec_true fact23) (dec_false fact13) (dec_true fact30) (dec_true fact34) (dec_true fact40) (dec_true fact45) (dec_true fact49) (dec_true fact373) (dec_false fact56) (dec_false fact61) (dec_false fact65) (dec_false fact68) (dec_false fact71) (dec_true fact82) (dec_true fact109) (dec_false fact375) (dec_false fact377) (dec_false fact117) (dec_false fact86) (dec_false fact89) (dec_false fact92) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨fact79, fact55⟩, realises70⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨Shared00.fact184, Shared00.fact183, Shared00.fact178, Shared00.fact186, Shared00.fact205, Shared00.fact201, Shared00.fact188, Shared00.fact194, Shared00.fact197, Shared00.fact207, Shared00.fact189, Shared00.fact196, Shared00.fact195, Shared00.fact199, Shared00.fact185, Shared00.fact204, Shared00.fact200, Shared00.fact180, Shared00.fact202, Shared00.fact206, Shared00.fact208, Shared00.fact193, Shared00.fact181, Shared00.fact203, Shared00.fact191, Shared00.fact192, Shared00.fact187, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false Shared00.fact184) (dec_false Shared00.fact183) (dec_false Shared00.fact178) (dec_true Shared00.fact186) (dec_false Shared00.fact205) (dec_false Shared00.fact201) (dec_false Shared00.fact188) (dec_false Shared00.fact194) (dec_false Shared00.fact197) (dec_false Shared00.fact207) (dec_false Shared00.fact189) (dec_false Shared00.fact196) (dec_false Shared00.fact195) (dec_false Shared00.fact199) (dec_true Shared00.fact185) (dec_false Shared00.fact204) (dec_false Shared00.fact200) (dec_false Shared00.fact180) (dec_false Shared00.fact202) (dec_false Shared00.fact206) (dec_true Shared00.fact208) (dec_false Shared00.fact193) (dec_true Shared00.fact181) (dec_false Shared00.fact203) (dec_false Shared00.fact191) (dec_false Shared00.fact192) (dec_false Shared00.fact187) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨Shared00.fact179, Shared00.fact182⟩, realises76⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact158, fact157, fact130, fact137, fact141, fact132, fact144, fact146, fact150, fact153, fact160, fact149, fact148, fact182, fact159, fact140, fact167, fact139, fact170, fact382, fact175, fact155, fact156, fact179, fact183, fact185, fact187, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact158) (dec_false fact157) (dec_false fact130) (dec_true fact137) (dec_false fact141) (dec_true fact132) (dec_true fact144) (dec_false fact146) (dec_false fact150) (dec_false fact153) (dec_false fact160) (dec_false fact149) (dec_false fact148) (dec_false fact182) (dec_true fact159) (dec_false fact140) (dec_false fact167) (dec_false fact139) (dec_false fact170) (dec_false fact382) (dec_true fact175) (dec_true fact155) (dec_true fact156) (dec_false fact179) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact134, fact133⟩, realises80⟩
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨fact386, fact387, fact389, fact391, fact393, fact394, fact397, fact398, fact399, fact400, fact402, fact407, fact408, fact409, fact412, fact410, fact413, fact411, fact401, fact414, fact415, fact416, fact417, fact406, fact418, fact419, fact420, fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true fact386) (dec_true fact387) (dec_true fact389) (dec_true fact391) (dec_true fact393) (dec_true fact394) (dec_true fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_true fact402) (dec_true fact407) (dec_true fact408) (dec_false fact409) (dec_false fact412) (dec_true fact410) (dec_true fact413) (dec_true fact411) (dec_true fact401) (dec_true fact414) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_true fact406) (dec_true fact418) (dec_true fact419) (dec_true fact420) (dec_true fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨fact405, fact422⟩, realises178⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
