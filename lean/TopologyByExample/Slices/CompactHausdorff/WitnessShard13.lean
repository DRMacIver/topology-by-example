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
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
import TopologyByExample.Spaces.NovakCompleteNormal
import TopologyByExample.Spaces.NovakPair
import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
  propLogic96 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (sp5)) (Y := (Circle)))
private theorem fact1 : ¬(Countable (sp4)) :=
  propLogic96 _ _ _ Shared03.fact84 («conditional_rule.sum-countable» (X := (sp5)) (Y := (Circle)))
private theorem fact2 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
private theorem fact3 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact2 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact4 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic40 _ _ fact3 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact5 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact76 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact6 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ fact5 Shared03.fact72 («conditional_rule.sum-cardinality-at-most-c» (X := (sp5)) (Y := (Circle)))
private theorem fact7 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic119 _ _ _ Shared02.fact131 Shared02.fact231 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact8 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic100 _ _ _ fact7 Shared03.fact108 («conditional_rule.sum-weight-at-most-c» (X := (sp5)) (Y := (Circle)))
private theorem fact9 : ¬(FirstCountableTopology (sp6)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp6)))
private theorem fact11 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ fact10 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact12 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic98 _ _ _ fact11 («conditional_rule.sum-metrizable» (X := (sp5)) (Y := (Circle)))
private theorem fact13 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic40 _ _ Shared03.fact274 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
private theorem fact14 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic119 _ _ _ Shared02.fact97 fact13 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact15 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic100 _ _ _ fact14 Shared03.fact104 («conditional_rule.sum-separable» (X := (sp5)) (Y := (Circle)))
private theorem fact16 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ Shared03.fact274 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact17 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic40 _ _ fact16 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact18 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ Shared02.fact98 fact17 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact19 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact18 Shared03.fact86 («conditional_rule.sum-countable-chain-condition» (X := (sp5)) (Y := (Circle)))
private theorem fact20 : ¬(FirstCountableTopology (sp5)) :=
  propLogic89 _ _ _ fact9 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact21 : ¬(FirstCountableTopology (sp4)) :=
  propLogic98 _ _ _ fact20 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (Circle)))
private theorem fact22 : FrechetUrysohnSpace (sp5) :=
  propLogic119 _ _ _ Shared02.fact118 Shared02.fact221 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact23 : FrechetUrysohnSpace (sp4) :=
  propLogic100 _ _ _ fact22 Shared03.fact98 («conditional_rule.sum-frechet-urysohn» (X := (sp5)) (Y := (Circle)))
private theorem fact24 : SequentialSpace (sp6) :=
  propLogic1 _ _ Shared02.fact221 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)))
private theorem fact25 : SequentialSpace (sp5) :=
  propLogic119 _ _ _ Shared02.fact123 fact24 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact26 : SequentialSpace (sp4) :=
  propLogic100 _ _ _ fact25 Shared03.fact105 («conditional_rule.sum-sequential» (X := (sp5)) (Y := (Circle)))
private theorem fact27 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp6)))
private theorem fact28 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact246 fact27 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact29 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic100 _ _ _ fact28 Shared03.fact91 («conditional_rule.sum-countable-tightness» (X := (sp5)) (Y := (Circle)))
private theorem fact30 : TopologyByExample.RadialSpace (sp5) :=
  propLogic119 _ _ _ Shared02.fact121 Shared02.fact223 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact31 : TopologyByExample.RadialSpace (sp4) :=
  propLogic100 _ _ _ fact30 Shared03.fact102 («conditional_rule.sum-radial» (X := (sp5)) (Y := (Circle)))
private theorem fact32 : SeqCompactSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact233 Shared02.fact219 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact33 : SeqCompactSpace (sp4) :=
  propLogic100 _ _ _ fact32 Shared03.fact106 («conditional_rule.sum-sequentially-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact34 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic102 _ _ _ Shared03.fact96 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp5)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic121 _ _ _ Shared02.fact89 Shared02.fact220 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact36 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic103 _ _ _ fact35 Shared03.fact78 («conditional_rule.sum-contains-beta-nat» (X := (sp5)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic76 _ _ _ Shared03.fact274 Shared03.fact273 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact38 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact39 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic43 _ _ fact38 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact40 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic89 _ _ _ fact39 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact41 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic98 _ _ _ fact40 («conditional_rule.sum-perfectly-normal» (X := (sp5)) (Y := (Circle)))
private theorem fact42 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact43 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic43 _ _ fact42 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact44 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic89 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact45 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic98 _ _ _ fact44 («conditional_rule.sum-hereditarily-paracompact» (X := (sp5)) (Y := (Circle)))
private theorem fact46 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact215 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic98 _ _ _ fact46 («conditional_rule.sum-completely-normal» (X := (sp5)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic89 _ _ _ fact48 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic98 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (sp5)) (Y := (Circle)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact103 («conditional_rule.sum-scattered» (X := (sp5)) (Y := (Circle)))
private theorem fact52 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact109 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (Circle)))
private theorem fact53 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic96 _ _ _ Shared03.fact95 («conditional_rule.sum-extremally-disconnected» (X := (sp5)) (Y := (Circle)))
private theorem fact54 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic96 _ _ _ Shared03.fact97 («conditional_rule.sum-f-space» (X := (sp5)) (Y := (Circle)))
private theorem fact55 : CompactSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact213 Shared02.fact211 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact56 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic104 _ _ _ _ _ fact55 Shared03.fact68 Shared03.fact100 («conditional_rule.sum-linearly-orderable-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact57 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic52 _ _ fact2 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact58 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact59 : ¬(Countable (sp6)) :=
  propLogic42 _ _ fact58 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem fact60 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic8 _ _ _ Shared02.fact225 fact59 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (sp6)))
private theorem fact61 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic89 _ _ _ fact60 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact62 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic98 _ _ _ fact61 («conditional_rule.sum-dyadic» (X := (sp5)) (Y := (Circle)))
private theorem fact63 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic5 _ _ _ fact17 fact10 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp6)) (h2 := h2))
private theorem fact64 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic89 _ _ _ fact63 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact65 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic98 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact66 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic24 _ _ _ fact13 fact10 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp6)))
private theorem fact67 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic89 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact68 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic98 _ _ _ fact67 («conditional_rule.sum-corson-compact» (X := (sp5)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition69 : Nonempty (ℕ → Bool) := by
  have h135 : Nonempty (ℕ → Bool) := inferInstance
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nonempty (sp5) := by
  have h136 : Nonempty (ℕ → Bool) := condition69
  let : Nonempty (ℕ → Bool) := h136
  have h134 : Nonempty (sp5) := inferInstance
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty Circle := by
  have h138 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h138
private theorem fact72 : ¬(PreconnectedSpace (sp4)) :=
  have _h137 : Nonempty (sp5) := condition70
  have _h139 : Nonempty Circle := condition71
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (sp5)) (Y := (Circle)))
private theorem fact73 : CompactSpace (sp4) :=
  propLogic100 _ _ _ fact55 Shared03.fact68 («conditional_rule.sum-compact» (X := (sp5)) (Y := (Circle)))
private theorem fact74 : T2Space (sp5) :=
  propLogic119 _ _ _ Shared03.fact229 Shared02.fact218 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact75 : T2Space (sp4) :=
  propLogic100 _ _ _ fact74 Shared03.fact70 («conditional_rule.sum-t2» (X := (sp5)) (Y := (Circle)))
private theorem fact76 : ¬(Finite (sp5)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact77 : ¬(Countable (sp5)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact78 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic67 _ _ _ Shared03.fact262 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact80 : ZeroDimensionalSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact268 Shared02.fact235 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact81 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact82 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact83 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact213 Shared02.fact211 Shared02.fact222 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact84 : TotallyDisconnectedSpace (sp5) :=
  propLogic119 _ _ _ Shared02.fact129 Shared02.fact228 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact85 : ¬(DiscreteTopology (sp5)) :=
  propLogic67 _ _ _ Shared03.fact227 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact86 : ¬(PreconnectedSpace (sp5)) :=
  propLogic24 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact87 : ¬(Finite (sp7)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact88 : ¬(Countable (sp7)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact89 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem fact90 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact91 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic78 _ _ _ fact89 fact90 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem fact92 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ fact91 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact93 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
private theorem fact94 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem fact95 : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem fact96 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem fact97 : RegularSpace (Ultrafilter ℕ) :=
  propLogic20 _ _ _ fact94 fact96 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem fact98 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic22 _ _ _ fact93 fact97 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact99 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic119 _ _ _ Shared02.fact131 fact98 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact100 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
private theorem fact101 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact102 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)))
private theorem fact103 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic89 _ _ _ fact102 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact104 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic119 _ _ _ Shared02.fact97 fact93 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact105 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)))
private theorem fact106 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ Shared02.fact98 fact105 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact107 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic29 _ _ _ _ fact95 fact94 fact91 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
private theorem fact108 : ¬(FirstCountableTopology (sp7)) :=
  propLogic89 _ _ _ fact107 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact109 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem fact110 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic53 _ _ _ _ fact95 fact94 fact109 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact111 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)))
private theorem fact112 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic89 _ _ _ fact111 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact113 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem fact114 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ fact113 fact109 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact115 : ¬(SequentialSpace (sp7)) :=
  propLogic89 _ _ _ fact114 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact116 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem fact117 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem fact118 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem fact119 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
private theorem fact120 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic50 _ _ _ _ _ fact117 fact95 fact94 fact119 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem fact121 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic52 _ _ fact120 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact122 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic89 _ _ _ fact121 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact123 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic89 _ _ _ fact110 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact124 : ¬(SeqCompactSpace (sp7)) :=
  propLogic89 _ _ _ fact109 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact125 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact126 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic142 _ _ _ fact120 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact127 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic89 _ _ _ fact101 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact128 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact94 fact100 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact129 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic89 _ _ _ fact128 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact130 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic89 _ _ _ fact100 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact131 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact132 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic89 _ _ _ fact131 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact133 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic67 _ _ _ Shared03.fact262 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact134 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic31 _ _ _ fact116 fact94 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
private theorem fact135 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
private theorem fact136 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic37 _ _ _ _ fact94 fact135 fact96 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
private theorem fact137 : ZeroDimensionalSpace (sp7) :=
  propLogic119 _ _ _ Shared03.fact268 fact136 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact138 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact139 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h261 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * -
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h260 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) fact100 h261
  exact h260
private theorem fact141 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact213 fact95 fact140 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact142 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic38 _ _ _ fact116 fact94 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem fact143 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic39 _ _ fact142 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)))
private theorem fact144 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic56 _ _ _ fact119 fact143 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact145 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic89 _ _ _ fact144 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact146 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ fact105 fact102 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact147 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic89 _ _ _ fact146 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact148 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic24 _ _ _ fact93 fact102 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)))
private theorem fact149 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic89 _ _ _ fact148 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact150 : TotallyDisconnectedSpace (sp7) :=
  propLogic119 _ _ _ Shared02.fact129 fact135 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact151 : ¬(DiscreteTopology (sp7)) :=
  propLogic67 _ _ _ Shared03.fact227 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact152 : ¬(PreconnectedSpace (sp7)) :=
  propLogic24 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7)))
private theorem fact153 : CompactSpace (sp7) :=
  propLogic119 _ _ _ Shared03.fact213 fact95 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact154 : T2Space (sp7) :=
  propLogic119 _ _ _ Shared03.fact229 fact94 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact155 : ¬(Finite (sp3)) :=
  propLogic67 _ _ _ Shared01.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact156 : ¬(Countable (sp3)) :=
  propLogic67 _ _ _ Shared01.fact135 («conditional_rule.sum-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact157 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact320 Shared03.fact148 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact158 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic119 _ _ _ Shared02.fact341 Shared03.fact198 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact159 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact128 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact160 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact195 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact161 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared03.fact164 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact162 : ¬(FirstCountableTopology (sp3)) :=
  propLogic67 _ _ _ Shared02.fact332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact163 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic67 _ _ _ Shared02.fact331 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact164 : ¬(SequentialSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact165 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact166 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic67 _ _ _ Shared02.fact334 («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact167 : SeqCompactSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact338 Shared03.fact197 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic120 _ _ _ Shared01.fact146 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact169 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic121 _ _ _ Shared01.fact131 Shared03.fact156 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact170 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact150 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact171 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact147 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact172 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact122 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact173 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact134 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact174 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact337 Shared03.fact194 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact175 : ZeroDimensionalSpace (sp3) :=
  propLogic119 _ _ _ Shared01.fact153 Shared03.fact201 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact176 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic67 _ _ _ Shared01.fact143 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact177 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact142 («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact178 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared02.fact322 Shared03.fact149 Shared01.fact148 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact179 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact127 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact180 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact140 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact181 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic67 _ _ _ Shared01.fact133 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h344 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition183 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h346 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h346
private theorem fact184 : ¬(PreconnectedSpace (sp3)) :=
  have _h345 : Nonempty TopologyByExample.FranklinCompact.Space := condition182
  have _h347 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition183
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact185 : CompactSpace (sp3) :=
  propLogic119 _ _ _ Shared02.fact322 Shared03.fact149 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact186 : T2Space (sp3) :=
  propLogic119 _ _ _ Shared02.fact327 Shared03.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact187 : ¬(Finite (sp0)) :=
  propLogic109 _ _ _ Shared03.fact184 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact188 : ¬(Countable (sp0)) :=
  propLogic109 _ _ _ Shared03.fact163 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact189 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic190 _ _ _ Shared03.fact148 Shared02.fact181 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact190 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic190 _ _ _ Shared03.fact198 Shared02.fact208 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact191 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact192 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact195 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact193 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic109 _ _ _ Shared03.fact164 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact194 : ¬(FirstCountableTopology (sp0)) :=
  propLogic109 _ _ _ Shared03.fact171 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact195 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact158 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact196 : ¬(SequentialSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact197 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact198 : TopologyByExample.RadialSpace (sp0) :=
  propLogic190 _ _ _ Shared03.fact192 Shared02.fact203 («conditional_rule.sum-radial» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact199 : SeqCompactSpace (sp0) :=
  propLogic190 _ _ _ Shared03.fact197 Shared02.fact193 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact200 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic114 _ _ _ Shared03.fact182 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact201 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic191 _ _ _ Shared03.fact156 Shared02.fact194 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact202 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact190 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact203 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact186 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact204 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic111 _ _ _ Shared02.fact190 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact205 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact188 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact206 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic190 _ _ _ Shared03.fact194 Shared02.fact206 («conditional_rule.sum-scattered» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact207 : ZeroDimensionalSpace (sp0) :=
  propLogic190 _ _ _ Shared03.fact201 Shared02.fact210 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact208 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic109 _ _ _ Shared03.fact179 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact209 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact183 («conditional_rule.sum-f-space» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact210 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic125 _ _ _ _ _ Shared03.fact149 Shared02.fact183 Shared02.fact202 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact211 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact173 («conditional_rule.sum-dyadic» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact212 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact174 («conditional_rule.sum-eberlein-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact213 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic109 _ _ _ Shared03.fact159 («conditional_rule.sum-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h410 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := by
  have h411 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition214
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h411
  have h412 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition214
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h412
  have h409 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  exact h409
private theorem fact216 : ¬(PreconnectedSpace (sp0)) :=
  have _h408 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition183
  have _h413 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := condition215
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact217 : CompactSpace (sp0) :=
  propLogic190 _ _ _ Shared03.fact149 Shared02.fact183 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact218 : T2Space (sp0) :=
  propLogic190 _ _ _ Shared03.fact180 Shared02.fact191 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OmegaOne)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact219 : ¬(Finite (sp1)) :=
  propLogic67 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact220 : ¬(Countable (sp1)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact221 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ Shared03.fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact222 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic67 _ _ _ Shared03.fact206 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic67 _ _ _ Shared00.fact129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact224 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact255 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact225 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared03.fact242 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact226 : ¬(FirstCountableTopology (sp1)) :=
  propLogic67 _ _ _ Shared03.fact216 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact227 : FrechetUrysohnSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact247 Shared02.fact221 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact228 : SequentialSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact248 fact24 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact229 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact249 fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact230 : TopologyByExample.RadialSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact254 Shared02.fact223 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact231 : SeqCompactSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact235 Shared02.fact219 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact232 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic120 _ _ _ Shared00.fact124 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact233 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic121 _ _ _ Shared01.fact344 Shared02.fact220 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact234 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact217 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact235 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic89 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact236 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic89 _ _ _ Shared02.fact215 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact237 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact256 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact238 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact234 Shared02.fact225 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact239 : ZeroDimensionalSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact271 Shared02.fact235 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact240 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic67 _ _ _ Shared00.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact241 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic67 _ _ _ Shared00.fact125 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact242 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact204 Shared02.fact211 Shared03.fact258 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact243 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic67 _ _ _ Shared00.fact120 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact244 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic89 _ _ _ fact63 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact245 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic89 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact246 : TotallyDisconnectedSpace (sp1) :=
  propLogic119 _ _ _ Shared00.fact132 Shared02.fact228 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact247 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ _ Shared03.fact204 Shared00.fact121 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact248 : ¬(DiscreteTopology (sp1)) :=
  propLogic67 _ _ _ fact247 («conditional_rule.sum-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact249 : ¬(PreconnectedSpace (sp1)) :=
  propLogic24 _ _ _ fact246 fact248 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact250 : CompactSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact204 Shared02.fact211 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact251 : T2Space (sp1) :=
  propLogic119 _ _ _ Shared03.fact205 Shared02.fact218 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact252 : ¬(Finite (sp2)) :=
  propLogic98 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact253 : ¬(Countable (sp2)) :=
  propLogic98 _ _ _ Shared03.fact123 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact254 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact112 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact255 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic100 _ _ _ Shared03.fact147 Shared02.fact231 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact256 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact125 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact257 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact139 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact258 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared03.fact126 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact259 : ¬(FirstCountableTopology (sp2)) :=
  propLogic98 _ _ _ Shared03.fact124 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact260 : FrechetUrysohnSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact128 Shared02.fact221 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact261 : SequentialSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact129 fact24 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact262 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact130 fact27 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact263 : TopologyByExample.RadialSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact143 Shared02.fact223 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact264 : SeqCompactSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact119 Shared02.fact219 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact265 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic106 _ _ _ Shared03.fact137 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact266 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic103 _ _ _ Shared03.fact120 Shared02.fact220 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact267 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact142 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact268 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic96 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact269 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic96 _ _ _ Shared02.fact215 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact270 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact140 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact271 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact144 Shared02.fact225 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact272 : ZeroDimensionalSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact116 Shared02.fact235 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact273 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic98 _ _ _ Shared03.fact136 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact274 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact138 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact275 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact114 Shared02.fact211 Shared03.fact141 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact276 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ Shared03.fact133 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact277 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact63 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact278 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact279 : TotallyDisconnectedSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact146 Shared02.fact228 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact280 : ¬(DiscreteTopology (sp2)) :=
  propLogic98 _ _ _ Shared03.fact132 («conditional_rule.sum-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact281 : ¬(PreconnectedSpace (sp2)) :=
  propLogic24 _ _ _ fact279 fact280 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp2)))
private theorem fact282 : CompactSpace (sp2) :=
  propLogic100 _ _ _ Shared03.fact114 Shared02.fact211 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact283 : T2Space (sp2) :=
  propLogic100 _ _ _ Shared03.fact118 Shared02.fact218 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact284 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
private theorem fact285 : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact286 : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact285 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact287 : ¬(Finite TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact286 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact288 : ¬(Finite (sp6)) :=
  propLogic42 _ _ fact287 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.RationalSequence)))
private theorem fact289 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
private theorem fact290 : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence)))
private theorem fact291 : SequentialSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact290 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RationalSequence)))
private theorem fact292 : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogic4 _ _ Shared03.fact275 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact293 : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence)))
private theorem fact294 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic21 _ _ _ fact291 fact293 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact295 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogic32 _ _ _ Shared03.fact280 fact294 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact296 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic0 _ _ fact295 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence)))
private theorem fact297 : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogic24 _ _ _ Shared03.fact276 fact294 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact298 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic43 _ _ fact297 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem fact299 : CompletelyRegularSpace (sp6) :=
  propLogic87 _ _ _ _ Shared03.fact276 Shared03.fact277 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
private theorem fact300 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic145 _ _ _ _ fact299 fact17 fact298 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp6)) (h3 := h3))
private theorem fact301 : ¬(DiscreteTopology (sp6)) :=
  propLogic79 _ _ fact286 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact302 : ¬(PreconnectedSpace (sp6)) :=
  propLogic24 _ _ _ Shared02.fact228 fact301 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact303 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic4 _ _ Shared02.fact255 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact304 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic24 _ _ _ Shared02.fact268 fact303 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact305 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem fact306 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
private theorem fact307 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic24 _ _ _ fact135 fact306 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
private theorem fact308 : Subsingleton Unit := inferInstance
private theorem fact309 : Finite Unit :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact310 : Countable Unit :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Unit)))
private theorem fact311 : Cardinal.mk Unit < Cardinal.continuum :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Unit)))
private theorem fact312 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogic0 _ _ fact311 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Unit)) (h1 := h1))
private theorem fact313 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
private theorem fact314 : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit)))
private theorem fact315 : DiscreteTopology Unit :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem fact316 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
private theorem fact317 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem fact318 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
private theorem fact319 : PreirreducibleSpace Unit :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (Unit)))
private theorem fact320 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (Unit)))
private theorem fact321 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
private theorem fact322 : FrechetUrysohnSpace Unit :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit)))
private theorem fact323 : SequentialSpace Unit :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Unit)))
private theorem fact324 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit)))
private theorem fact325 : TopologyByExample.CountablyTightSpace Unit :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Unit)))
private theorem fact326 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
private theorem fact327 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
private theorem fact328 : CompactSpace Unit :=
  propLogic57 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h629 : (CompactSpace Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * -
      let X : Type _ := Unit
      intro h1 h2
      let : CompactSpace Unit := h1
      let : TopologyByExample.EmbeddableInRealLine Unit := h2
      exact («conditional_rule.compact-embeddable-in-real-line-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h626 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic31 (CompactSpace Unit) (TopologyByExample.EmbeddableInRealLine Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) fact328 fact327 h629
    exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : TopologyByExample.RadialSpace Unit := by
  first
  | infer_instance
  |
    have h630 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → (TopologyByExample.RadialSpace Unit) := by
      clear * -
      let X : Type _ := Unit
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace Unit)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace Unit)
    have h625 : TopologyByExample.RadialSpace Unit := propLogic1 (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (TopologyByExample.RadialSpace Unit) fact329 h630
    exact h625
private theorem fact331 : SeqCompactSpace Unit :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
private theorem fact332 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic52 _ _ fact309 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit)))
private theorem fact333 : PerfectlyNormalSpace Unit :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
private theorem fact334 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
private theorem fact335 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic13 _ _ fact334 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Unit)))
private theorem fact336 : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Unit)))
private theorem fact337 : TopologyByExample.ScatteredSpace Unit :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact338 : ZeroDimensionalSpace Unit :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact339 : ExtremallyDisconnected Unit :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
private theorem fact340 : TopologyByExample.FSpace Unit :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Unit)))
private theorem fact341 : TopologyByExample.DyadicSpace Unit :=
  propLogic38 _ _ _ fact328 fact316 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Unit)))
private theorem fact342 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogic38 _ _ _ fact328 fact316 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Unit)))
private theorem fact343 : TopologyByExample.CorsonCompactSpace Unit :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit)))
private theorem fact344 : PreconnectedSpace Unit :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact345 : T2Space Unit :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Unit)))
-- 0011011011111100000000000000: sum(sum(cantor-set, rational-sequence-compactification), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(Countable (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (Cardinal.mk (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (TopologicalSpace.SeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (∀ S : Set (Set (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (FrechetUrysohnSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SequentialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.CountablyTightSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.RadialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SeqCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PerfectlyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(CompletelyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ExtremallyDisconnected (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), @OrderTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) := ⟨fact0, fact1, fact6, fact8, fact12, fact15, fact19, fact21, fact23, fact26, fact29, fact31, fact33, fact34, fact36, fact41, fact45, fact47, fact50, fact51, fact52, fact53, fact54, fact56, fact62, fact65, fact68, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) = (fun i ↦ (16236 : Nat).testBit i.val) :=
  Core.mk_realises 16236 (dec_false fact0) (dec_false fact1) (dec_true fact6) (dec_true fact8) (dec_false fact12) (dec_true fact15) (dec_true fact19) (dec_false fact21) (dec_true fact23) (dec_true fact26) (dec_true fact29) (dec_true fact31) (dec_true fact33) (dec_true fact34) (dec_false fact36) (dec_false fact41) (dec_false fact45) (dec_false fact47) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact62) (dec_false fact65) (dec_false fact68) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16236 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), inferInstance, ⟨fact73, fact75⟩, realises12⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact76, fact77, fact5, fact7, fact11, fact14, fact18, fact20, fact22, fact25, fact28, fact30, fact32, fact78, fact35, fact40, fact44, fact46, fact49, fact79, fact80, fact81, fact82, fact83, fact61, fact64, fact67, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact76) (dec_false fact77) (dec_true fact5) (dec_true fact7) (dec_false fact11) (dec_true fact14) (dec_true fact18) (dec_false fact20) (dec_true fact22) (dec_true fact25) (dec_true fact28) (dec_true fact30) (dec_true fact32) (dec_true fact78) (dec_false fact35) (dec_false fact40) (dec_false fact44) (dec_false fact46) (dec_false fact49) (dec_false fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact61) (dec_false fact64) (dec_false fact67) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact55, fact74⟩, realises41⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact87, fact88, fact92, fact99, fact103, fact104, fact106, fact108, fact112, fact115, fact122, fact123, fact124, fact125, fact126, fact127, fact129, fact130, fact132, fact133, fact137, fact138, fact139, fact141, fact145, fact147, fact149, fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact87) (dec_false fact88) (dec_false fact92) (dec_true fact99) (dec_false fact103) (dec_true fact104) (dec_true fact106) (dec_false fact108) (dec_false fact112) (dec_false fact115) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact129) (dec_false fact130) (dec_false fact132) (dec_false fact133) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact141) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact153, fact154⟩, realises52⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact185, fact186⟩, realises61⟩
-- 0011000000011100000110000000: sum(omega-one-plus-one, product(fort-uncountable, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  Core.mk_realises 1587212 (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact217, fact218⟩, realises67⟩
-- 0000000011111100000110000000: sum(fort-two-to-c, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  Core.mk_realises 1588992 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_true fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact250, fact251⟩, realises68⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact282, fact283⟩, realises69⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨fact288, fact59, fact4, Shared02.fact231, fact10, fact13, fact17, fact9, Shared02.fact221, fact24, fact27, Shared02.fact223, Shared02.fact219, fact296, Shared02.fact220, fact39, fact43, Shared02.fact215, fact48, Shared02.fact225, Shared02.fact235, fact298, fact300, Shared02.fact222, fact60, fact63, fact66, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false fact288) (dec_false fact59) (dec_true fact4) (dec_true Shared02.fact231) (dec_false fact10) (dec_true fact13) (dec_true fact17) (dec_false fact9) (dec_true Shared02.fact221) (dec_true fact24) (dec_true fact27) (dec_true Shared02.fact223) (dec_true Shared02.fact219) (dec_true fact296) (dec_false Shared02.fact220) (dec_false fact39) (dec_false fact43) (dec_false Shared02.fact215) (dec_false fact48) (dec_true Shared02.fact225) (dec_true Shared02.fact235) (dec_false fact298) (dec_false fact300) (dec_false Shared02.fact222) (dec_false fact60) (dec_false fact63) (dec_false fact66) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨Shared02.fact211, Shared02.fact218⟩, realises70⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨Shared02.fact244, Shared02.fact243, Shared02.fact238, Shared02.fact246, Shared02.fact265, Shared02.fact261, Shared02.fact248, Shared02.fact254, Shared02.fact257, Shared02.fact267, Shared02.fact249, Shared02.fact256, Shared02.fact255, Shared02.fact259, Shared02.fact245, Shared02.fact264, Shared02.fact260, Shared02.fact240, Shared02.fact262, Shared02.fact266, Shared02.fact268, Shared02.fact253, Shared02.fact241, Shared02.fact263, Shared02.fact251, Shared02.fact252, Shared02.fact247, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false Shared02.fact244) (dec_false Shared02.fact243) (dec_false Shared02.fact238) (dec_true Shared02.fact246) (dec_false Shared02.fact265) (dec_false Shared02.fact261) (dec_false Shared02.fact248) (dec_false Shared02.fact254) (dec_false Shared02.fact257) (dec_false Shared02.fact267) (dec_false Shared02.fact249) (dec_false Shared02.fact256) (dec_false Shared02.fact255) (dec_false Shared02.fact259) (dec_true Shared02.fact245) (dec_false Shared02.fact264) (dec_false Shared02.fact260) (dec_false Shared02.fact240) (dec_false Shared02.fact262) (dec_false Shared02.fact266) (dec_true Shared02.fact268) (dec_false Shared02.fact253) (dec_true Shared02.fact241) (dec_false Shared02.fact263) (dec_false Shared02.fact251) (dec_false Shared02.fact252) (dec_false Shared02.fact247) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨Shared02.fact239, Shared02.fact242⟩, realises76⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact119, fact118, fact91, fact98, fact102, fact93, fact105, fact107, fact111, fact114, fact121, fact110, fact109, fact143, fact120, fact101, fact128, fact100, fact131, fact305, fact136, fact116, fact117, fact140, fact144, fact146, fact148, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact119) (dec_false fact118) (dec_false fact91) (dec_true fact98) (dec_false fact102) (dec_true fact93) (dec_true fact105) (dec_false fact107) (dec_false fact111) (dec_false fact114) (dec_false fact121) (dec_false fact110) (dec_false fact109) (dec_false fact143) (dec_true fact120) (dec_false fact101) (dec_false fact128) (dec_false fact100) (dec_false fact131) (dec_false fact305) (dec_true fact136) (dec_true fact116) (dec_true fact117) (dec_false fact140) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact95, fact94⟩, realises80⟩
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨fact309, fact310, fact312, fact314, fact316, fact317, fact320, fact321, fact322, fact323, fact325, fact330, fact331, fact332, fact335, fact333, fact336, fact334, fact324, fact337, fact338, fact339, fact340, fact329, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true fact309) (dec_true fact310) (dec_true fact312) (dec_true fact314) (dec_true fact316) (dec_true fact317) (dec_true fact320) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact325) (dec_true fact330) (dec_true fact331) (dec_false fact332) (dec_false fact335) (dec_true fact333) (dec_true fact336) (dec_true fact334) (dec_true fact324) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_true fact329) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_true fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨fact328, fact345⟩, realises178⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
