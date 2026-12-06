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
private theorem fact0 : Subsingleton Unit := inferInstance
private theorem fact1 : Finite Unit :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact2 : Countable Unit :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Unit)))
private theorem fact3 : Cardinal.mk Unit < Cardinal.continuum :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Unit)))
private theorem fact4 : Cardinal.mk Unit ≤ Cardinal.continuum :=
  propLogic1 _ _ fact3 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (Unit)) (h1 := h1))
private theorem fact5 : SecondCountableTopology Unit :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
private theorem fact6 : TopologyByExample.WeightAtMostContinuum Unit :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Unit)))
private theorem fact7 : DiscreteTopology Unit :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
private theorem fact8 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Unit)))
private theorem fact9 : TopologicalSpace.SeparableSpace Unit :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem fact10 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
private theorem fact11 : PreirreducibleSpace Unit :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (Unit)))
private theorem fact12 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (Unit)))
private theorem fact13 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
private theorem fact14 : FrechetUrysohnSpace Unit :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Unit)))
private theorem fact15 : SequentialSpace Unit :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Unit)))
private theorem fact16 : TopologyByExample.HereditarilySeparableSpace Unit :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Unit)))
private theorem fact17 : TopologyByExample.CountablyTightSpace Unit :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Unit)))
private theorem fact18 : TopologyByExample.RadialSpace Unit :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Unit)))
private theorem fact19 : SeqCompactSpace Unit :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
private theorem fact20 : ¬(TopologyByExample.HasNontrivialConvergentSequence Unit) :=
  propLogic20 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Unit)))
private theorem fact21 : PerfectlyNormalSpace Unit :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
private theorem fact22 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
private theorem fact23 : ¬(TopologyByExample.ContainsBetaNat Unit) :=
  propLogic3 _ _ fact22 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Unit)))
private theorem fact24 : TopologyByExample.HereditarilyParacompactSpace Unit :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Unit)))
private theorem fact25 : TopologyByExample.ScatteredSpace Unit :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Unit)))
private theorem fact26 : ZeroDimensionalSpace Unit :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Unit)))
private theorem fact27 : ExtremallyDisconnected Unit :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
private theorem fact28 : TopologyByExample.FSpace Unit :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Unit)))
private theorem fact29 : CompactSpace Unit :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Unit)))
private theorem fact30 : T2Space Unit :=
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h62 : (CompactSpace Unit) → (T2Space Unit) → (Countable Unit) → (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) := by
      clear * - 
      let X : Type _ := Unit
      intro h1 h2 h3
      let : CompactSpace Unit := h1
      let : T2Space Unit := h2
      let : Countable Unit := h3
      exact («conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := X) : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have h57 : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := propLogic28 (CompactSpace Unit) (Countable Unit) (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) (T2Space Unit) fact29 fact30 fact2 h62
    exact h57
private theorem fact32 : TopologyByExample.DyadicSpace Unit :=
  propLogic2 _ _ _ fact29 fact8 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Unit)))
private theorem fact33 : TopologyByExample.EberleinCompactSpace Unit :=
  propLogic2 _ _ _ fact29 fact8 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Unit)))
private theorem fact34 : TopologyByExample.CorsonCompactSpace Unit :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Unit)))
private theorem fact35 : TopologyByExample.BiconnectedSpace Unit :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Unit)))
private theorem fact36 : PreconnectedSpace Unit :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Unit)))
private theorem fact37 : ¬(FirstCountableTopology (sp6)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
private theorem fact38 : ¬(SecondCountableTopology (sp6)) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp6)))
private theorem fact39 : ¬(Finite (sp6)) :=
  propLogic12 _ _ fact38 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact40 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
private theorem fact41 : ¬(Cardinal.mk TopologyByExample.RationalSequence < Cardinal.continuum) :=
  propLogic20 _ _ fact40 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact42 : ¬(Countable TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact43 : ¬(Countable (sp6)) :=
  propLogic138 _ _ fact42 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.RationalSequence)))
private theorem fact44 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic1 _ _ fact40 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
private theorem fact45 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic135 _ _ fact44 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact46 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic136 _ _ _ _ Shared01.fact181 Shared01.fact180 Shared01.fact187 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact47 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (sp6)))
private theorem fact48 : TopologicalSpace.SeparableSpace (sp6) :=
  propLogic135 _ _ Shared01.fact178 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
private theorem fact49 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ Shared01.fact178 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact50 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic135 _ _ fact49 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
private theorem fact51 : FrechetUrysohnSpace (sp6) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem fact52 : SequentialSpace (sp6) :=
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp6)))
private theorem fact53 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (sp6)))
private theorem fact54 : TopologyByExample.RadialSpace (sp6) :=
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact55 : SeqCompactSpace (sp6) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem fact56 : FirstCountableTopology TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instFirstCountableTopology
private theorem fact57 : FrechetUrysohnSpace TopologyByExample.RationalSequence :=
  propLogic7 _ _ fact56 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RationalSequence)))
private theorem fact58 : SequentialSpace TopologyByExample.RationalSequence :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RationalSequence)))
private theorem fact59 : ¬(TopologyByExample.FullyT4Space TopologyByExample.RationalSequence) :=
  propLogic12 _ _ Shared01.fact179 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact60 : ¬(DiscreteTopology TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact59 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.RationalSequence)))
private theorem fact61 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RationalSequence) :=
  propLogic31 _ _ _ fact58 fact60 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact62 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RationalSequence :=
  propLogic34 _ _ _ Shared01.fact184 fact61 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact63 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.RationalSequence)))
private theorem fact64 : T2Space (sp6) :=
  propLogic90 _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem fact65 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic17 _ _ _ fact64 fact55 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact66 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ Shared01.fact178 Shared01.fact177 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
private theorem fact67 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact68 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic60 _ _ fact67 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact69 : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact70 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic60 _ _ fact69 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact71 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic60 _ _ Shared01.fact179 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact72 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) := TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
private theorem fact73 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic135 _ _ Shared01.fact183 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem fact74 : ZeroDimensionalSpace (sp6) :=
  propLogic97 _ _ _ Shared01.fact188 Shared01.fact181 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact75 : ¬(ExtremallyDisconnected TopologyByExample.RationalSequence) :=
  propLogic8 _ _ _ Shared01.fact180 fact61 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact76 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic60 _ _ fact75 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.RationalSequence)))
private theorem fact77 : CompletelyRegularSpace (sp6) :=
  propLogic139 _ _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
private theorem fact78 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic122 _ _ _ _ fact77 fact50 fact76 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp6)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h146 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h145 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) fact71 h146
  exact h145
private theorem fact80 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic4 _ _ _ fact73 fact43 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (sp6)))
private theorem fact81 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic21 _ _ _ fact50 fact47 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp6)) (h2 := h2))
private theorem fact82 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic8 _ _ _ fact48 fact47 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp6)))
private theorem fact83 : T1Space (sp6) :=
  propLogic135 _ _ Shared01.fact184 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem fact84 : TotallyDisconnectedSpace (sp6) :=
  propLogic25 _ _ _ fact73 fact83 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp6)))
private theorem fact85 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.not_pseudocompactSpace
private theorem fact86 : ¬(CountablyCompactSpace TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact85 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RationalSequence)))
private theorem fact87 : ¬(CompactSpace TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact88 : ¬(DiscreteTopology (sp6)) :=
  propLogic74 _ _ fact87 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.RationalSequence)))
private theorem fact89 : ¬(PreconnectedSpace (sp6)) :=
  propLogic8 _ _ _ fact84 fact88 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp6)))
private theorem fact90 : CompactSpace (sp6) :=
  propLogic89 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact91 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
private theorem fact92 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
private theorem fact93 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
private theorem fact94 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
private theorem fact95 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic53 _ _ _ fact91 fact94 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
private theorem fact96 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
private theorem fact97 : T2Space (Ultrafilter ℕ) := inferInstance
private theorem fact98 : CompactSpace (Ultrafilter ℕ) := inferInstance
private theorem fact99 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
private theorem fact100 : RegularSpace (Ultrafilter ℕ) :=
  propLogic33 _ _ _ fact97 fact99 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
private theorem fact101 : TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ) :=
  propLogic15 _ _ _ fact96 fact100 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Ultrafilter ℕ)))
private theorem fact102 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
private theorem fact103 : ¬(PerfectlyNormalSpace (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact104 : ¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact103 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Ultrafilter ℕ)))
private theorem fact105 : ∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Ultrafilter ℕ)))
private theorem fact106 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic5 _ _ _ _ fact98 fact97 fact95 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Ultrafilter ℕ)))
private theorem fact107 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
private theorem fact108 : ¬(TopologyByExample.RadialSpace (Ultrafilter ℕ)) :=
  propLogic39 _ _ _ _ fact98 fact97 fact107 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact109 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact108 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Ultrafilter ℕ)))
private theorem fact110 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
private theorem fact111 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic21 _ _ _ fact110 fact107 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
private theorem fact112 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
private theorem fact113 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
private theorem fact114 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic36 _ _ _ _ _ fact113 fact98 fact97 fact93 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
private theorem fact115 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic20 _ _ fact114 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact116 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ _ fact112 fact97 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
private theorem fact117 : ¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ)) :=
  propLogic37 _ _ fact116 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)))
private theorem fact118 : ¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ)) :=
  propLogic4 _ _ _ fact97 fact102 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (Ultrafilter ℕ)))
private theorem fact119 : ¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Ultrafilter ℕ)))
private theorem fact120 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
private theorem fact121 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic25 _ _ _ fact112 fact97 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
private theorem fact122 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
private theorem fact123 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic40 _ _ _ _ fact97 fact122 fact99 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := by
  have h216 : (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) → (CompletelyNormalSpace (Ultrafilter ℕ)) := by
    clear * - 
    let X : Type _ := Ultrafilter ℕ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (Ultrafilter ℕ))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (Ultrafilter ℕ))
  have h215 : ¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (Ultrafilter ℕ)) (∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder) fact102 h216
  exact h215
private theorem fact125 : ¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ)) :=
  propLogic44 _ _ _ fact93 fact117 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact126 : ¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ)) :=
  propLogic21 _ _ _ fact105 fact104 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (Ultrafilter ℕ)) (h2 := h2))
private theorem fact127 : ¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact96 fact104 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (Ultrafilter ℕ)))
private theorem fact128 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic12 _ _ fact120 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
private theorem fact129 : ¬(PreconnectedSpace (Ultrafilter ℕ)) :=
  propLogic8 _ _ _ fact122 fact128 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
private theorem fact130 : ¬(IndiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic12 _ _ Shared01.fact208 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact131 : ¬(PreconnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ _ Shared01.fact221 fact130 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.StoneCechRemainder)))
private theorem fact132 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact133 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact134 : ¬(Finite (sp4)) :=
  propLogic87 _ _ _ fact133 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact135 : T1Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact170 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact136 : T1Space (sp4) :=
  propLogic88 _ _ _ fact135 fact83 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact137 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h243 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h242 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact137 h243
    exact h242
private theorem fact139 : NormalSpace (ℕ → Bool) :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
private theorem fact140 : NormalSpace (sp6) :=
  propLogic139 _ _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact141 : NormalSpace (sp4) :=
  propLogic88 _ _ _ fact139 fact140 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact142 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic92 _ _ _ fact68 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact143 : ¬(Countable (sp4)) :=
  propLogic148 _ _ _ _ fact136 fact141 fact142 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp4)))
private theorem fact144 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact145 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact144 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact146 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic88 _ _ _ fact145 fact45 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact147 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact148 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic88 _ _ _ fact147 fact46 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact149 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic92 _ _ _ fact47 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact150 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact166 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact151 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic88 _ _ _ fact150 fact48 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact152 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
private theorem fact153 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic88 _ _ _ fact152 fact50 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact154 : ¬(FirstCountableTopology (sp4)) :=
  propLogic92 _ _ _ fact37 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact155 : FirstCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact163 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact156 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact157 : FrechetUrysohnSpace (sp4) :=
  propLogic88 _ _ _ fact156 fact51 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact158 : SequentialSpace (ℕ → Bool) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact159 : SequentialSpace (sp4) :=
  propLogic88 _ _ _ fact158 fact52 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact160 : SecondCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact162 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact161 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact162 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact163 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic88 _ _ _ fact162 fact53 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h291 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h290 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic7 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact137 h291
    exact h290
private theorem fact165 : TopologyByExample.RadialSpace (sp4) :=
  propLogic88 _ _ _ fact164 fact54 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact166 : SeqCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact167 : SeqCompactSpace (sp4) :=
  propLogic88 _ _ _ fact166 fact55 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 _ _ _ fact166 fact133 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact169 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic94 _ _ _ fact168 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact170 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact171 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic95 _ _ _ fact170 fact65 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact172 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic92 _ _ _ fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact173 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic92 _ _ _ fact71 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact174 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic92 _ _ _ fact72 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact175 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact153 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact176 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic87 _ _ _ fact175 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact177 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact151 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact178 : ZeroDimensionalSpace (sp4) :=
  propLogic88 _ _ _ fact177 fact74 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact179 : T2Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact169 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact180 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact166 fact133 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact181 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact182 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic87 _ _ _ fact181 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact183 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact152 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact184 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact183 fact179 fact168 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact185 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic87 _ _ _ fact184 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact186 : CompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact149 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact187 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact186 fact90 fact79 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact188 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic92 _ _ _ fact80 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact189 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic92 _ _ _ fact81 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact190 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic92 _ _ _ fact82 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact191 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact172 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
private theorem fact192 : TotallyDisconnectedSpace (sp4) :=
  propLogic88 _ _ _ fact191 fact84 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact193 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact153 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact194 : ¬(DiscreteTopology (sp4)) :=
  propLogic87 _ _ _ fact193 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact195 : ¬(PreconnectedSpace (sp4)) :=
  propLogic8 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact196 : CompactSpace (sp4) :=
  propLogic88 _ _ _ fact186 fact90 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact197 : T2Space (sp4) :=
  propLogic88 _ _ _ fact179 fact64 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact198 : ¬(Finite (sp7)) :=
  propLogic87 _ _ _ fact133 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact199 : CompactSpace (sp7) :=
  propLogic88 _ _ _ fact186 fact98 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact200 : ¬(SeqCompactSpace (sp7)) :=
  propLogic92 _ _ _ fact107 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact201 : ¬(Countable (sp7)) :=
  propLogic50 _ _ _ fact199 fact200 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (sp7)))
private theorem fact202 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ fact95 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact203 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic88 _ _ _ fact147 fact101 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact204 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic92 _ _ _ fact104 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact205 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic88 _ _ _ fact150 fact96 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact206 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic88 _ _ _ fact152 fact105 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact207 : ¬(FirstCountableTopology (sp7)) :=
  propLogic92 _ _ _ fact106 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact208 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic92 _ _ _ fact109 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact209 : ¬(SequentialSpace (sp7)) :=
  propLogic92 _ _ _ fact111 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact210 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic92 _ _ _ fact115 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact211 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic92 _ _ _ fact108 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact212 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic94 _ _ _ fact168 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact213 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic120 _ _ _ fact114 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact214 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic92 _ _ _ fact103 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact215 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic92 _ _ _ fact118 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact216 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic92 _ _ _ fact102 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact217 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic92 _ _ _ fact119 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact218 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic87 _ _ _ fact175 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact219 : ZeroDimensionalSpace (sp7) :=
  propLogic88 _ _ _ fact177 fact123 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact220 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic87 _ _ _ fact181 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact221 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic87 _ _ _ fact184 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact222 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact186 fact98 fact124 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact223 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic92 _ _ _ fact125 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact224 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic92 _ _ _ fact126 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact225 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic92 _ _ _ fact127 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact226 : TotallyDisconnectedSpace (sp7) :=
  propLogic88 _ _ _ fact191 fact122 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact227 : ¬(DiscreteTopology (sp7)) :=
  propLogic87 _ _ _ fact193 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact228 : ¬(PreconnectedSpace (sp7)) :=
  propLogic8 _ _ _ fact226 fact227 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp7)))
private theorem fact229 : T2Space (sp7) :=
  propLogic88 _ _ _ fact179 fact97 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Ultrafilter ℕ)))
private theorem fact230 : ¬(Finite (sp5)) :=
  propLogic87 _ _ _ fact133 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact231 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact214 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact232 : ¬(Countable (sp5)) :=
  propLogic12 _ _ fact231 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact233 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared01.fact191 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact234 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic88 _ _ _ fact147 Shared01.fact199 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact235 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact218 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact236 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared01.fact201 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact237 : ¬(FirstCountableTopology (sp5)) :=
  propLogic92 _ _ _ Shared01.fact207 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact238 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact210 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact239 : ¬(SequentialSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact220 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact240 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact202 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact241 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact209 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact242 : ¬(SeqCompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact208 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact243 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic94 _ _ _ fact168 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact244 : TopologyByExample.ContainsBetaNat (sp5) :=
  propLogic120 _ _ _ Shared01.fact198 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact245 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact217 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact246 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact213 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact247 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact193 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact248 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact215 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact249 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic87 _ _ _ fact175 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact250 : ZeroDimensionalSpace (sp5) :=
  propLogic88 _ _ _ fact177 Shared01.fact221 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact251 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic87 _ _ _ fact181 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact252 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic87 _ _ _ fact184 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact253 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact186 Shared01.fact192 Shared01.fact216 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact254 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact204 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact255 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact205 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact256 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact200 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact257 : ¬(PreconnectedSpace (sp5)) :=
  have _h476 : Nonempty (ℕ → Bool) := inferInstance
  have _h477 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact258 : CompactSpace (sp5) :=
  propLogic88 _ _ _ fact186 Shared01.fact192 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact259 : T2Space (sp5) :=
  propLogic88 _ _ _ fact179 Shared01.fact195 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact260 : ¬(Finite (sp0)) :=
  propLogic87 _ _ _ Shared02.fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact261 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic87 _ _ _ Shared02.fact132 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact262 : ¬(Countable (sp0)) :=
  propLogic12 _ _ fact261 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact263 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared02.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact264 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic87 _ _ _ Shared02.fact118 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact265 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic87 _ _ _ Shared02.fact148 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact266 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared02.fact135 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact267 : ¬(FirstCountableTopology (sp0)) :=
  propLogic87 _ _ _ Shared02.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact268 : FrechetUrysohnSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact130 fact51 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact269 : SequentialSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact136 fact52 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact270 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact137 fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact271 : TopologyByExample.RadialSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact131 fact54 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact272 : SeqCompactSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact134 fact55 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact273 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic94 _ _ _ Shared02.fact143 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact274 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic95 _ _ _ Shared02.fact129 fact65 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact275 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic87 _ _ _ Shared02.fact149 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact276 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic92 _ _ _ fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact277 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic92 _ _ _ fact71 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact278 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic87 _ _ _ Shared02.fact146 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact279 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact123 fact73 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact280 : ZeroDimensionalSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact124 fact74 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact281 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic87 _ _ _ Shared02.fact142 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact282 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic87 _ _ _ Shared02.fact144 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact283 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic98 _ _ _ _ _ Shared02.fact116 fact90 Shared02.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact284 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic87 _ _ _ Shared02.fact139 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact285 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic92 _ _ _ fact81 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact286 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic92 _ _ _ fact82 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact287 : TotallyDisconnectedSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact151 fact84 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact288 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ Shared02.fact116 Shared02.fact140 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact289 : ¬(DiscreteTopology (sp0)) :=
  propLogic87 _ _ _ fact288 («conditional_rule.sum-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact290 : ¬(PreconnectedSpace (sp0)) :=
  propLogic8 _ _ _ fact287 fact289 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)))
private theorem fact291 : CompactSpace (sp0) :=
  propLogic88 _ _ _ Shared02.fact116 fact90 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact292 : T2Space (sp0) :=
  propLogic88 _ _ _ Shared02.fact117 fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp6)))
private theorem fact293 : ¬(Finite (sp1)) :=
  propLogic61 _ _ _ Shared00.fact60 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact294 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact295 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact294 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact296 : Cardinal.mk (sp1) ≤ Cardinal.continuum :=
  propLogic76 _ _ _ Shared00.fact40 fact45 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact297 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic76 _ _ _ Shared00.fact73 fact46 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact298 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact51 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact299 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared00.fact52 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact300 : ¬(FirstCountableTopology (sp1)) :=
  propLogic61 _ _ _ Shared00.fact50 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact301 : FrechetUrysohnSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact54 fact51 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact302 : SequentialSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact55 fact52 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact303 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact56 fact53 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact304 : TopologyByExample.RadialSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact69 fact54 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact305 : SeqCompactSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact46 fact55 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact306 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic65 _ _ _ Shared00.fact63 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact307 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic86 _ _ _ Shared00.fact47 fact65 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact308 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact68 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact309 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic71 _ _ _ fact70 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact310 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic71 _ _ _ fact71 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact311 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact66 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact312 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact70 fact73 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact313 : ZeroDimensionalSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact43 fact74 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact314 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic61 _ _ _ Shared00.fact62 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact315 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact64 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact316 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ Shared00.fact41 fact90 Shared00.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact317 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic61 _ _ _ Shared00.fact59 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact318 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic71 _ _ _ fact81 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact319 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic71 _ _ _ fact82 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact320 : TotallyDisconnectedSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact72 fact84 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact321 : ¬(DiscreteTopology (sp1)) :=
  propLogic61 _ _ _ Shared00.fact58 («conditional_rule.sum-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact322 : ¬(PreconnectedSpace (sp1)) :=
  propLogic8 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact323 : CompactSpace (sp1) :=
  propLogic76 _ _ _ Shared00.fact41 fact90 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact324 : T2Space (sp1) :=
  propLogic76 _ _ _ Shared00.fact45 fact64 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp6)))
private theorem fact325 : ¬(Finite (sp2)) :=
  propLogic87 _ _ _ Shared00.fact93 («conditional_rule.sum-finite» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact326 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic138 _ _ Shared02.fact195 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact327 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic92 _ _ _ fact326 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact328 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact327 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact329 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact330 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic88 _ _ _ Shared00.fact74 fact329 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact331 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic89 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact332 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic90 _ _ _ Shared02.fact196 Shared02.fact199 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact333 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic26 _ _ _ _ fact331 fact332 fact329 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3))
private theorem fact334 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic88 _ _ _ Shared00.fact106 fact333 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact335 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact82 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact336 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic138 _ _ Shared02.fact188 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact337 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ fact336 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact338 : ¬(FirstCountableTopology (sp2)) :=
  propLogic87 _ _ _ Shared00.fact96 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact339 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact86 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact340 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact341 : ¬(SequentialSpace (sp2)) :=
  propLogic92 _ _ _ fact340 («conditional_rule.sum-sequential» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact342 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
private theorem fact343 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic91 _ _ _ Shared02.fact197 Shared02.fact192 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h647 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h644 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic6 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact342 fact343 h647
  exact h644
private theorem fact345 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic92 _ _ _ fact344 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact346 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact104 («conditional_rule.sum-radial» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact347 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic93 _ _ Shared02.fact191 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact348 : SeqCompactSpace (sp2) :=
  propLogic88 _ _ _ Shared00.fact97 fact347 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact349 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic94 _ _ _ Shared00.fact98 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact350 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact351 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic95 _ _ _ Shared00.fact85 fact350 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact352 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact103 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact353 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact99 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact354 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact76 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact355 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact100 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact356 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic135 _ _ Shared02.fact194 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact357 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic88 _ _ _ Shared00.fact77 fact356 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact358 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic97 _ _ _ Shared02.fact200 Shared02.fact199 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact359 : ZeroDimensionalSpace (sp2) :=
  propLogic88 _ _ _ Shared00.fact107 fact358 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact360 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic87 _ _ _ Shared00.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact361 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact94 («conditional_rule.sum-f-space» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact362 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic98 _ _ _ _ _ Shared00.fact75 fact331 Shared00.fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact363 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact81 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact364 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact92 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact365 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared00.fact87 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact366 : ¬(PreconnectedSpace (sp2)) :=
  have _h690 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  have _h691 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact367 : CompactSpace (sp2) :=
  propLogic88 _ _ _ Shared00.fact75 fact331 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact368 : T2Space (sp2) :=
  propLogic88 _ _ _ Shared00.fact78 fact332 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinCompact.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact369 : ¬(Finite (sp3)) :=
  propLogic71 _ _ _ Shared01.fact83 («conditional_rule.sum-finite» (X := (sp4)) (Y := (Circle)))
private theorem fact370 : T1Space (sp3) :=
  propLogic76 _ _ _ fact136 Shared01.fact108 («conditional_rule.sum-t1» (X := (sp4)) (Y := (Circle)))
private theorem fact371 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact109 («conditional_rule.sum-totally-path-disconnected» (X := (sp4)) (Y := (Circle)))
private theorem fact372 : ¬(Countable (sp3)) :=
  propLogic32 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp3)))
private theorem fact373 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic76 _ _ _ fact146 Shared01.fact72 («conditional_rule.sum-cardinality-at-most-c» (X := (sp4)) (Y := (Circle)))
private theorem fact374 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic76 _ _ _ fact148 Shared01.fact110 («conditional_rule.sum-weight-at-most-c» (X := (sp4)) (Y := (Circle)))
private theorem fact375 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic61 _ _ _ fact149 («conditional_rule.sum-metrizable» (X := (sp4)) (Y := (Circle)))
private theorem fact376 : TopologicalSpace.SeparableSpace (sp3) :=
  propLogic76 _ _ _ fact151 Shared01.fact105 («conditional_rule.sum-separable» (X := (sp4)) (Y := (Circle)))
private theorem fact377 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic76 _ _ _ fact153 Shared01.fact87 («conditional_rule.sum-countable-chain-condition» (X := (sp4)) (Y := (Circle)))
private theorem fact378 : ¬(FirstCountableTopology (sp3)) :=
  propLogic61 _ _ _ fact154 («conditional_rule.sum-first-countable» (X := (sp4)) (Y := (Circle)))
private theorem fact379 : FrechetUrysohnSpace (sp3) :=
  propLogic76 _ _ _ fact157 Shared01.fact98 («conditional_rule.sum-frechet-urysohn» (X := (sp4)) (Y := (Circle)))
private theorem fact380 : SequentialSpace (sp3) :=
  propLogic76 _ _ _ fact159 Shared01.fact106 («conditional_rule.sum-sequential» (X := (sp4)) (Y := (Circle)))
private theorem fact381 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic76 _ _ _ fact163 Shared01.fact92 («conditional_rule.sum-countable-tightness» (X := (sp4)) (Y := (Circle)))
private theorem fact382 : TopologyByExample.RadialSpace (sp3) :=
  propLogic76 _ _ _ fact165 Shared01.fact103 («conditional_rule.sum-radial» (X := (sp4)) (Y := (Circle)))
private theorem fact383 : SeqCompactSpace (sp3) :=
  propLogic76 _ _ _ fact167 Shared01.fact107 («conditional_rule.sum-sequentially-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact384 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic100 _ _ _ Shared01.fact96 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp4)) (Y := (Circle)))
private theorem fact385 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic86 _ _ _ fact171 Shared01.fact80 («conditional_rule.sum-contains-beta-nat» (X := (sp4)) (Y := (Circle)))
private theorem fact386 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic61 _ _ _ fact142 («conditional_rule.sum-perfectly-normal» (X := (sp4)) (Y := (Circle)))
private theorem fact387 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic61 _ _ _ fact172 («conditional_rule.sum-hereditarily-paracompact» (X := (sp4)) (Y := (Circle)))
private theorem fact388 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic61 _ _ _ fact173 («conditional_rule.sum-completely-normal» (X := (sp4)) (Y := (Circle)))
private theorem fact389 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic61 _ _ _ fact174 («conditional_rule.sum-hereditarily-separable» (X := (sp4)) (Y := (Circle)))
private theorem fact390 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact104 («conditional_rule.sum-scattered» (X := (sp4)) (Y := (Circle)))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact111 («conditional_rule.sum-zero-dimensional» (X := (sp4)) (Y := (Circle)))
private theorem fact392 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic71 _ _ _ Shared01.fact95 («conditional_rule.sum-extremally-disconnected» (X := (sp4)) (Y := (Circle)))
private theorem fact393 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact97 («conditional_rule.sum-f-space» (X := (sp4)) (Y := (Circle)))
private theorem fact394 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic101 _ _ _ _ _ fact196 Shared01.fact68 Shared01.fact100 («conditional_rule.sum-linearly-orderable-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact395 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic61 _ _ _ fact188 («conditional_rule.sum-dyadic» (X := (sp4)) (Y := (Circle)))
private theorem fact396 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic61 _ _ _ fact189 («conditional_rule.sum-eberlein-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact397 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic61 _ _ _ fact190 («conditional_rule.sum-corson-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact398 : ¬(PreconnectedSpace (sp3)) :=
  have h757 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h757
  have _h756 : Nonempty (sp4) := inferInstance
  have _h758 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (sp4)) (Y := (Circle)))
private theorem fact399 : CompactSpace (sp3) :=
  propLogic76 _ _ _ fact196 Shared01.fact68 («conditional_rule.sum-compact» (X := (sp4)) (Y := (Circle)))
private theorem fact400 : T2Space (sp3) :=
  propLogic76 _ _ _ fact197 Shared01.fact70 («conditional_rule.sum-t2» (X := (sp4)) (Y := (Circle)))
-- 1111111111111001111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (Finite Unit) ∧ (Countable Unit) ∧ (Cardinal.mk Unit ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (TopologicalSpace.SeparableSpace Unit) ∧ (∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Unit) ∧ (FrechetUrysohnSpace Unit) ∧ (SequentialSpace Unit) ∧ (TopologyByExample.CountablyTightSpace Unit) ∧ (TopologyByExample.RadialSpace Unit) ∧ (SeqCompactSpace Unit) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence Unit)) ∧ (¬(TopologyByExample.ContainsBetaNat Unit)) ∧ (PerfectlyNormalSpace Unit) ∧ (TopologyByExample.HereditarilyParacompactSpace Unit) ∧ (CompletelyNormalSpace Unit) ∧ (TopologyByExample.HereditarilySeparableSpace Unit) ∧ (TopologyByExample.ScatteredSpace Unit) ∧ (ZeroDimensionalSpace Unit) ∧ (ExtremallyDisconnected Unit) ∧ (TopologyByExample.FSpace Unit) ∧ (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace Unit) ∧ (TopologyByExample.EberleinCompactSpace Unit) ∧ (TopologyByExample.CorsonCompactSpace Unit) ∧ (PreconnectedSpace Unit) := ⟨fact1, fact2, fact4, fact6, fact8, fact9, fact12, fact13, fact14, fact15, fact17, fact18, fact19, fact20, fact23, fact21, fact24, fact22, fact16, fact25, fact26, fact27, fact28, fact31, fact32, fact33, fact34, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (Unit) = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  Core.mk_realises 268410879 (dec_true fact1) (dec_true fact2) (dec_true fact4) (dec_true fact6) (dec_true fact8) (dec_true fact9) (dec_true fact12) (dec_true fact13) (dec_true fact14) (dec_true fact15) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_false fact20) (dec_false fact23) (dec_true fact21) (dec_true fact24) (dec_true fact22) (dec_true fact16) (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_true fact28) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_true fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268410879 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, ⟨fact29, fact30⟩, realises36⟩
-- 0011011011111100000110000000: rational-sequence-compactification
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness73 : (¬(Finite (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(Countable (OnePoint TopologyByExample.RationalSequence))) ∧ (Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence))) ∧ (FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SequentialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.RationalSequence))) := ⟨fact39, fact43, fact45, fact46, fact47, fact48, fact50, fact37, fact51, fact52, fact53, fact54, fact55, fact63, fact65, fact68, fact70, fact71, fact72, fact73, fact74, fact76, fact78, fact79, fact80, fact81, fact82, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises73 : Core.studyRow (OnePoint TopologyByExample.RationalSequence) = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  Core.mk_realises 1589100 (dec_false fact39) (dec_false fact43) (dec_true fact45) (dec_true fact46) (dec_false fact47) (dec_true fact48) (dec_true fact50) (dec_false fact37) (dec_true fact51) (dec_true fact52) (dec_true fact53) (dec_true fact54) (dec_true fact55) (dec_true fact63) (dec_false fact65) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_false fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow73 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589100 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.RationalSequence), inferInstance, ⟨fact90, fact64⟩, realises73⟩
-- 0001011000000010000011100000: stone-cech-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(Finite (Ultrafilter ℕ))) ∧ (¬(Countable (Ultrafilter ℕ))) ∧ (¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (Ultrafilter ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Ultrafilter ℕ))) ∧ (TopologicalSpace.SeparableSpace (Ultrafilter ℕ)) ∧ (∀ S : Set (Set (Ultrafilter ℕ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (Ultrafilter ℕ))) ∧ (¬(FrechetUrysohnSpace (Ultrafilter ℕ))) ∧ (¬(SequentialSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.RadialSpace (Ultrafilter ℕ))) ∧ (¬(SeqCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat (Ultrafilter ℕ)) ∧ (¬(PerfectlyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (Ultrafilter ℕ))) ∧ (¬(CompletelyNormalSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ))) ∧ (ZeroDimensionalSpace (Ultrafilter ℕ)) ∧ (ExtremallyDisconnected (Ultrafilter ℕ)) ∧ (TopologyByExample.FSpace (Ultrafilter ℕ)) ∧ (¬(∃ o : LinearOrder (Ultrafilter ℕ), @OrderTopology (Ultrafilter ℕ) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.EberleinCompactSpace (Ultrafilter ℕ))) ∧ (¬(TopologyByExample.CorsonCompactSpace (Ultrafilter ℕ))) ∧ (¬(PreconnectedSpace (Ultrafilter ℕ))) := ⟨fact93, fact92, fact95, fact101, fact104, fact96, fact105, fact106, fact109, fact111, fact115, fact108, fact107, fact117, fact114, fact103, fact118, fact102, fact119, fact120, fact123, fact112, fact113, fact124, fact125, fact126, fact127, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (Ultrafilter ℕ) = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  Core.mk_realises 7356520 (dec_false fact93) (dec_false fact92) (dec_false fact95) (dec_true fact101) (dec_false fact104) (dec_true fact96) (dec_true fact105) (dec_false fact106) (dec_false fact109) (dec_false fact111) (dec_false fact115) (dec_false fact108) (dec_false fact107) (dec_false fact117) (dec_true fact114) (dec_false fact103) (dec_false fact118) (dec_false fact102) (dec_false fact119) (dec_false fact120) (dec_true fact123) (dec_true fact112) (dec_true fact113) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356520 : Nat).testBit i.val) :=
  ⟨(Ultrafilter ℕ), inferInstance, ⟨fact98, fact97⟩, realises74⟩
-- 0001000000000010000010100000: stone-cech-remainder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite TopologyByExample.StoneCechRemainder)) ∧ (¬(Countable TopologyByExample.StoneCechRemainder)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechRemainder)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechRemainder) ∧ (¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder)) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechRemainder) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechRemainder)) := ⟨Shared01.fact197, Shared01.fact196, Shared01.fact191, Shared01.fact199, Shared01.fact218, Shared01.fact214, Shared01.fact201, Shared01.fact207, Shared01.fact210, Shared01.fact220, Shared01.fact202, Shared01.fact209, Shared01.fact208, Shared01.fact212, Shared01.fact198, Shared01.fact217, Shared01.fact213, Shared01.fact193, Shared01.fact215, Shared01.fact219, Shared01.fact221, Shared01.fact206, Shared01.fact194, Shared01.fact216, Shared01.fact204, Shared01.fact205, Shared01.fact200, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.StoneCechRemainder) = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  Core.mk_realises 5259272 (dec_false Shared01.fact197) (dec_false Shared01.fact196) (dec_false Shared01.fact191) (dec_true Shared01.fact199) (dec_false Shared01.fact218) (dec_false Shared01.fact214) (dec_false Shared01.fact201) (dec_false Shared01.fact207) (dec_false Shared01.fact210) (dec_false Shared01.fact220) (dec_false Shared01.fact202) (dec_false Shared01.fact209) (dec_false Shared01.fact208) (dec_false Shared01.fact212) (dec_true Shared01.fact198) (dec_false Shared01.fact217) (dec_false Shared01.fact213) (dec_false Shared01.fact193) (dec_false Shared01.fact215) (dec_false Shared01.fact219) (dec_true Shared01.fact221) (dec_false Shared01.fact206) (dec_true Shared01.fact194) (dec_false Shared01.fact216) (dec_false Shared01.fact204) (dec_false Shared01.fact205) (dec_false Shared01.fact200) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechRemainder), inferInstance, ⟨Shared01.fact192, Shared01.fact195⟩, realises75⟩
-- 0011011011111100000010000000: sum(cantor-set, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact134, fact143, fact146, fact148, fact149, fact151, fact153, fact154, fact157, fact159, fact163, fact165, fact167, fact169, fact171, fact142, fact172, fact173, fact174, fact176, fact178, fact182, fact185, fact187, fact188, fact189, fact190, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  Core.mk_realises 1064812 (dec_false fact134) (dec_false fact143) (dec_true fact146) (dec_true fact148) (dec_false fact149) (dec_true fact151) (dec_true fact153) (dec_false fact154) (dec_true fact157) (dec_true fact159) (dec_true fact163) (dec_true fact165) (dec_true fact167) (dec_true fact169) (dec_false fact171) (dec_false fact142) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact176) (dec_true fact178) (dec_false fact182) (dec_false fact185) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064812 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact196, fact197⟩, realises97⟩
-- 0001011000000110000010000000: sum(cantor-set, stone-cech-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (∀ S : Set (Set ((ℕ → Bool) ⊕ (Ultrafilter ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (Ultrafilter ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Ultrafilter ℕ)))) := ⟨fact198, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact200, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((ℕ → Bool) ⊕ (Ultrafilter ℕ)) = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  Core.mk_realises 1073256 (dec_false fact198) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact200) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073256 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Ultrafilter ℕ)), inferInstance, ⟨fact199, fact229⟩, realises98⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact230, fact232, fact233, fact234, fact235, fact231, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false fact230) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact231) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact258, fact259⟩, realises99⟩
-- 0000000011111100000110000000: sum(fort-two-to-c, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact260, fact262, fact263, fact264, fact265, fact261, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  Core.mk_realises 1588992 (dec_false fact260) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact261) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1588992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact291, fact292⟩, realises123⟩
-- 0011000011111100000110000000: sum(fort-uncountable, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact293, fact295, fact296, fact297, fact298, fact294, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  Core.mk_realises 1589004 (dec_false fact293) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_false fact298) (dec_false fact294) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1589004 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact323, fact324⟩, realises130⟩
-- 0011000000001100000110000000: sum(franklin-compact, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact325, fact328, fact330, fact334, fact335, fact327, fact337, fact338, fact339, fact341, fact345, fact346, fact348, fact349, fact351, fact352, fact353, fact354, fact355, fact357, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  Core.mk_realises 1585164 (dec_false fact325) (dec_false fact328) (dec_true fact330) (dec_true fact334) (dec_false fact335) (dec_false fact327) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact341) (dec_false fact345) (dec_false fact346) (dec_true fact348) (dec_true fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact357) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585164 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FranklinCompact.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact367, fact368⟩, realises131⟩
-- 0011011011111100000000000000: sum(sum(cantor-set, rational-sequence-compactification), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(Countable (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (Cardinal.mk (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (TopologicalSpace.SeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (∀ S : Set (Set (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (FrechetUrysohnSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SequentialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.CountablyTightSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.RadialSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (SeqCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PerfectlyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(CompletelyNormalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(ExtremallyDisconnected (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(∃ o : LinearOrder (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), @OrderTopology (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) ∧ (¬(PreconnectedSpace (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)))) := ⟨fact369, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)) = (fun i ↦ (16236 : Nat).testBit i.val) :=
  Core.mk_realises 16236 (dec_false fact369) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_true fact376) (dec_true fact377) (dec_false fact378) (dec_true fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16236 : Nat).testBit i.val) :=
  ⟨(((ℕ → Bool) ⊕ (OnePoint TopologyByExample.RationalSequence)) ⊕ (Circle)), inferInstance, ⟨fact399, fact400⟩, realises147⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
