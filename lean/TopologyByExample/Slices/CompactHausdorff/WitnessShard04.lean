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
import TopologyByExample.Slices.CompactHausdorff.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp2 := (TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private theorem fact0 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
private theorem fact1 : ¬(Finite TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic10 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact2 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
private theorem fact3 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact4 : ¬(Countable TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic12 _ _ fact3 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact5 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact6 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact7 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact8 : ¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
  propLogic55 _ _ _ _ fact5 fact6 fact7 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h3 := h3))
private theorem fact9 : ¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic5 _ _ _ _ fact5 fact6 fact8 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact11 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact12 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
private theorem fact13 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic12 _ _ fact7 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact14 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h16 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h13 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic122 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact11 fact12 fact13 h16
  exact h13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact15 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h19 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h18 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic7 (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) fact12 h19
    exact h18
private theorem fact16 : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic58 _ _ _ _ _ fact5 fact6 fact15 fact8 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h4 := h4))
private theorem fact17 : ¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact18 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic12 _ _ fact17 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact19 : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h28 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h25 : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic15 (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) fact12 fact19 h28
    exact h25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h31 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h30 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic1 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact12 h31
    exact h30
private theorem fact22 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact23 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic16 _ _ _ fact19 fact9 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact24 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic13 _ _ _ _ fact5 fact6 fact18 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact25 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact26 : ¬(DiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic21 _ _ _ fact5 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact27 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic16 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact28 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic32 _ _ _ fact25 fact27 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact29 : ¬(IndiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic12 _ _ fact13 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact30 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic16 _ _ _ fact11 fact29 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact31 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact32 : ¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic8 _ _ _ fact6 fact31 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact33 : TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic2 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact34 : CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact35 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic9 _ _ _ _ fact34 fact6 fact0 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact36 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact37 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact38 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact39 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ Shared03.fact79 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact40 : NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic7 _ _ Shared03.fact82 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact41 : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic148 _ _ _ _ fact39 fact40 Shared03.fact103 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact42 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic7 _ _ Shared03.fact77 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact43 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic30 _ _ _ _ fact42 Shared03.fact79 Shared03.fact99 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact44 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 _ _ Shared03.fact93 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact45 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic8 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact46 : ¬(SecondCountableTopology (sp6)) :=
  have _h81 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared03.fact93 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact47 : ¬(Finite (sp6)) :=
  propLogic12 _ _ fact46 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact48 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact49 : ¬(Countable (sp6)) :=
  have _h85 : Nonempty (ℕ → Bool) := inferInstance
  have _h86 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic87 _ _ _ fact48 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact50 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  have _h89 : Nonempty (ℕ → Bool) := inferInstance
  have _h90 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic92 _ _ _ Shared03.fact81 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact51 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  have _h93 : Nonempty (ℕ → Bool) := inferInstance
  have _h94 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic92 _ _ _ Shared03.fact80 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h97 : Nonempty (ℕ → Bool) := inferInstance
  have _h98 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic92 _ _ _ Shared03.fact85 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact53 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h101 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared03.fact105 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact54 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h104 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared03.fact88 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact55 : ¬(FirstCountableTopology (sp6)) :=
  have _h107 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared03.fact87 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact56 : T1Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact170 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact57 : SeqCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact58 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact59 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 _ _ _ fact57 fact58 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact60 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic142 _ _ _ _ _ _ _ fact56 Shared03.fact89 fact59 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact61 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic12 _ _ fact60 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact62 : ¬(SequentialSpace (sp6)) :=
  have _h122 : Nonempty (ℕ → Bool) := inferInstance
  have _h123 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic143 _ _ _ Shared03.fact97 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact63 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h126 : Nonempty (ℕ → Bool) := inferInstance
  have _h127 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic143 _ _ _ Shared03.fact89 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact64 : SeqCompactSpace (sp6) :=
  propLogic141 _ _ _ fact57 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h132 : Nonempty (ℕ → Bool) := inferInstance
  have _h133 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic94 _ _ _ fact59 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact66 : T2Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact169 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact67 : T2Space (sp6) :=
  propLogic141 _ _ _ fact66 Shared03.fact79 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact68 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic17 _ _ _ fact67 fact64 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact69 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h142 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ Shared03.fact103 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact70 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h145 : Nonempty (ℕ → Bool) := inferInstance
  have _h146 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic143 _ _ _ Shared03.fact84 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact71 : FirstCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact163 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact72 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact153 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact73 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic81 _ _ _ _ _ _ _ _ _ Shared03.fact103 fact56 fact71 fact72 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact74 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h155 : Nonempty (ℕ → Bool) := inferInstance
  have _h156 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic143 _ _ _ Shared03.fact102 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact75 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact153 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact76 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h161 : Nonempty (ℕ → Bool) := inferInstance
  have _h162 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic87 _ _ _ fact75 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact77 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact151 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact78 : ZeroDimensionalSpace (sp6) :=
  propLogic141 _ _ _ fact77 fact43 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact79 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact80 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact66 fact79 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact81 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h173 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic60 _ _ fact80 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact82 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact152 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact83 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact82 fact66 fact59 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact84 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h180 : Nonempty (ℕ → Bool) := inferInstance
  have _h181 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic144 _ _ _ fact83 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h184 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h183 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) fact73 h184
  exact h183
private theorem fact86 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h186 : Nonempty (ℕ → Bool) := inferInstance
  have _h187 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic92 _ _ _ Shared03.fact91 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact87 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h190 : Nonempty (ℕ → Bool) := inferInstance
  have _h191 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic92 _ _ _ Shared03.fact92 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact88 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h194 : Nonempty (ℕ → Bool) := inferInstance
  have _h195 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic92 _ _ _ Shared03.fact86 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact89 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ Shared03.fact154 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact90 : ¬(PreconnectedSpace (sp6)) :=
  have _h200 : Nonempty (ℕ → Bool) := inferInstance
  have _h201 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic87 _ _ _ fact89 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact91 : CompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact149 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact92 : CompactSpace (sp6) :=
  propLogic141 _ _ _ fact91 Shared03.fact77 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact93 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic60 _ _ Shared00.fact120 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact94 : ¬(SecondCountableTopology (sp5)) :=
  have _h211 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact93 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact95 : ¬(Finite (sp5)) :=
  propLogic12 _ _ fact94 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact96 : ¬(Countable (sp5)) :=
  have _h215 : Nonempty (ℕ → Bool) := inferInstance
  have _h216 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic87 _ _ _ fact48 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact97 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact98 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact97 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact99 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic135 _ _ Shared00.fact108 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact100 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic141 _ _ _ fact98 fact99 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact101 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact102 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic136 _ _ _ _ Shared00.fact123 Shared00.fact121 Shared00.fact124 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact103 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic141 _ _ _ fact101 fact102 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact104 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic60 _ _ Shared00.fact118 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact105 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact104 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact106 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h235 : Nonempty (ℕ → Bool) := inferInstance
  have _h236 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic92 _ _ _ fact105 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact107 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact166 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact108 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic135 _ _ Shared00.fact112 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact109 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic141 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact110 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact111 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic91 _ _ _ Shared00.fact122 Shared00.fact116 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact112 : ¬(FirstCountableTopology (sp5)) :=
  have _h249 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact111 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact113 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
private theorem fact114 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h253 : Nonempty (ℕ → Bool) := inferInstance
  have _h254 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic143 _ _ _ fact113 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact115 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic12 _ _ fact114 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact116 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
private theorem fact117 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact118 : ¬(SequentialSpace (sp5)) :=
  have _h260 : Nonempty (ℕ → Bool) := inferInstance
  have _h261 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic143 _ _ _ fact117 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact119 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h264 : Nonempty (ℕ → Bool) := inferInstance
  have _h265 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic143 _ _ _ fact116 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact120 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic1 _ _ Shared00.fact114 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact121 : SeqCompactSpace (sp5) :=
  propLogic141 _ _ _ fact57 fact120 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact122 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h272 : Nonempty (ℕ → Bool) := inferInstance
  have _h273 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic94 _ _ _ fact59 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact123 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic90 _ _ _ Shared00.fact121 Shared00.fact123 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact124 : T2Space (sp5) :=
  propLogic141 _ _ _ fact66 fact123 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact125 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic17 _ _ _ fact124 fact121 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact126 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h282 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact104 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact127 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic60 _ _ Shared00.fact117 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact128 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h287 : Nonempty (ℕ → Bool) := inferInstance
  have _h288 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic143 _ _ _ fact127 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact129 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic81 _ _ _ _ _ _ _ _ _ fact104 fact56 fact71 fact72 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact130 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact131 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h295 : Nonempty (ℕ → Bool) := inferInstance
  have _h296 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic143 _ _ _ fact130 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h299 : Nonempty (ℕ → Bool) := inferInstance
  have _h300 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic87 _ _ _ fact75 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact133 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
private theorem fact134 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact135 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic40 _ _ _ _ Shared00.fact121 fact134 Shared00.fact123 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact136 : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic97 _ _ _ fact135 Shared00.fact123 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact137 : ZeroDimensionalSpace (sp5) :=
  propLogic141 _ _ _ fact77 fact136 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact138 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h311 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic60 _ _ fact80 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact139 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h314 : Nonempty (ℕ → Bool) := inferInstance
  have _h315 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic144 _ _ _ fact83 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact140 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic89 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h321 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h320 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic12 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) fact113 h321
  exact h320
private theorem fact142 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h322 : Nonempty (ℕ → Bool) := inferInstance
  have _h323 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic149 _ _ _ _ _ fact140 fact141 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact143 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic135 _ _ Shared00.fact119 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact144 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic138 _ _ Shared00.fact111 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact145 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4 _ _ _ fact143 fact144 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact146 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h332 : Nonempty (ℕ → Bool) := inferInstance
  have _h333 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic92 _ _ _ fact145 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact147 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic135 _ _ Shared00.fact113 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact148 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic21 _ _ _ fact147 fact105 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
private theorem fact149 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h340 : Nonempty (ℕ → Bool) := inferInstance
  have _h341 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic92 _ _ _ fact148 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact150 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact113 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact151 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact150 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact152 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h348 : Nonempty (ℕ → Bool) := inferInstance
  have _h349 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic92 _ _ _ fact151 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact153 : ¬(PreconnectedSpace (sp5)) :=
  have _h352 : Nonempty (ℕ → Bool) := inferInstance
  have _h353 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic87 _ _ _ fact89 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact154 : CompactSpace (sp5) :=
  propLogic141 _ _ _ fact91 fact140 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact155 : ¬(SecondCountableTopology (sp0)) :=
  have _h359 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic60 _ _ Shared00.fact154 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact156 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact155 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact157 : ¬(Countable (sp0)) :=
  have _h363 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h364 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact138 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact158 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic62 _ _ fact99 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact159 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic33 _ _ _ Shared00.fact127 fact158 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (h1 := h1) (h2 := h2))
private theorem fact160 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic62 _ _ fact102 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact161 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic33 _ _ _ Shared00.fact169 fact160 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact162 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h375 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h376 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact135 («conditional_rule.product-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact163 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic62 _ _ fact108 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact164 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic33 _ _ _ Shared00.fact133 fact163 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact165 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp0)))
private theorem fact166 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic73 _ _ fact111 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact167 : ¬(FirstCountableTopology (sp0)) :=
  have _h387 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ fact166 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact168 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic74 _ _ fact116 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact169 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h393 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h394 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic70 _ _ _ fact168 («conditional_rule.product-radial-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact170 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic12 _ _ fact169 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact171 : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic73 _ _ fact117 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact172 : ¬(SequentialSpace (sp0)) :=
  have _h400 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h401 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic70 _ _ _ fact171 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact173 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic150 _ _ _ _ fact140 fact123 fact116 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact174 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  have _h406 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h407 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic70 _ _ _ fact173 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact175 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic62 _ _ fact120 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact176 : SeqCompactSpace (sp0) :=
  propLogic33 _ _ _ Shared00.fact168 fact175 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact177 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h414 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h415 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic65 _ _ _ Shared00.fact160 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact178 : T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact179 : T2Space (sp0) :=
  propLogic33 _ _ _ Shared00.fact148 fact178 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact180 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic17 _ _ _ fact179 fact176 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact181 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h424 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic60 _ _ Shared00.fact134 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact182 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h427 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h428 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic68 _ _ _ Shared00.fact161 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact183 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h431 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic60 _ _ Shared00.fact129 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact184 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h434 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h435 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic68 _ _ _ Shared00.fact137 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact185 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h438 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h439 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact167 («conditional_rule.product-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h442 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h443 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact170 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact187 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h446 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic60 _ _ Shared00.fact153 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact188 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h449 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h450 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic68 _ _ _ Shared00.fact156 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact189 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h453 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h454 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic69 _ _ _ _ _ Shared00.fact128 Shared00.fact162 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact190 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h457 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h458 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact146 («conditional_rule.product-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact191 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h461 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h462 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact147 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact192 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h465 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h466 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic61 _ _ _ Shared00.fact136 («conditional_rule.product-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact193 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic89 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact194 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact195 : PreconnectedSpace (sp0) :=
  propLogic33 _ _ _ Shared00.fact131 fact194 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact196 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  have _h476 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic7 _ _ fact140 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact197 : CompactSpace (sp0) :=
  propLogic33 _ _ _ Shared00.fact128 fact196 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact198 : ¬(Finite (sp7)) :=
  propLogic87 _ _ _ fact58 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact199 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact105 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact200 : ¬(Countable (sp7)) :=
  propLogic12 _ _ fact199 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact201 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared03.fact81 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact202 : ¬(TopologyByExample.WeightAtMostContinuum (sp7)) :=
  propLogic92 _ _ _ Shared03.fact80 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact203 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact85 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact204 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared03.fact88 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact205 : ¬(FirstCountableTopology (sp7)) :=
  propLogic92 _ _ _ Shared03.fact87 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact206 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact98 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact207 : ¬(SequentialSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact97 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact208 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact89 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact209 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h503 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h502 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic7 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact209 h503
    exact h502
private theorem fact211 : TopologyByExample.RadialSpace (sp7) :=
  propLogic88 _ _ _ fact210 Shared03.fact104 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact212 : SeqCompactSpace (sp7) :=
  propLogic88 _ _ _ fact57 Shared03.fact100 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact213 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic94 _ _ _ fact59 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h512 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h511 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact209 h512
    exact h511
private theorem fact215 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact216 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic95 _ _ _ fact215 Shared03.fact83 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact217 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact103 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact218 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact84 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact219 : CompletelyNormalSpace (sp7) :=
  propLogic88 _ _ _ fact214 Shared03.fact82 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact220 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact102 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact221 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic87 _ _ _ fact75 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact222 : ZeroDimensionalSpace (sp7) :=
  propLogic88 _ _ _ fact77 fact43 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact223 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic87 _ _ _ fact80 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact224 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic87 _ _ _ fact83 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h532 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)))
    have h531 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic124 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact91 Shared03.fact77 fact209 Shared03.fact78 h532
    exact h531
private theorem fact226 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact91 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact227 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact92 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact228 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic92 _ _ _ Shared03.fact86 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact229 : ¬(PreconnectedSpace (sp7)) :=
  have _h540 : Nonempty (ℕ → Bool) := inferInstance
  have _h541 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact230 : CompactSpace (sp7) :=
  propLogic88 _ _ _ fact91 Shared03.fact77 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact231 : T2Space (sp7) :=
  propLogic88 _ _ _ fact66 Shared03.fact79 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact232 : ¬(Finite (sp3)) :=
  propLogic61 _ _ _ Shared03.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact233 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact105 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact234 : ¬(Countable (sp3)) :=
  propLogic12 _ _ fact233 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact235 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic61 _ _ _ Shared03.fact81 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact236 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic61 _ _ _ Shared03.fact80 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact237 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact85 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact238 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic61 _ _ _ Shared03.fact88 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact239 : ¬(FirstCountableTopology (sp3)) :=
  propLogic61 _ _ _ Shared03.fact87 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact240 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact98 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact241 : ¬(SequentialSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact97 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact242 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact243 : TopologyByExample.RadialSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact104 Shared00.fact166 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact244 : SeqCompactSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact100 Shared00.fact168 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact245 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic65 _ _ _ Shared03.fact101 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact246 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic86 _ _ _ Shared03.fact83 Shared00.fact132 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact247 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact103 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact248 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact84 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact249 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic71 _ _ _ Shared00.fact129 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact250 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact102 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic71 _ _ _ Shared00.fact167 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic71 _ _ _ Shared00.fact170 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact253 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic61 _ _ _ Shared03.fact96 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact254 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact95 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact255 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic101 _ _ _ _ _ Shared03.fact77 Shared00.fact128 Shared00.fact162 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact256 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact91 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact257 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact92 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact258 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact86 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact259 : ¬(PreconnectedSpace (sp3)) :=
  have _h602 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h603 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact260 : CompactSpace (sp3) :=
  propLogic76 _ _ _ Shared03.fact77 Shared00.fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact261 : T2Space (sp3) :=
  propLogic76 _ _ _ Shared03.fact79 Shared00.fact148 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact262 : ¬(Finite (sp1)) :=
  propLogic87 _ _ _ Shared03.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact263 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact105 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact264 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact263 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact265 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared03.fact81 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact266 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic87 _ _ _ Shared03.fact80 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact267 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact85 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact268 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared03.fact88 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact269 : ¬(FirstCountableTopology (sp1)) :=
  propLogic87 _ _ _ Shared03.fact87 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact270 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact98 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact271 : ¬(SequentialSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact97 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact272 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact273 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem fact274 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic7 _ _ fact273 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact275 : TopologyByExample.RadialSpace (sp1) :=
  propLogic88 _ _ _ Shared03.fact104 fact274 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact276 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem fact277 : SeqCompactSpace (sp1) :=
  propLogic88 _ _ _ Shared03.fact100 fact276 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact278 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic94 _ _ _ Shared03.fact101 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact279 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic90 _ _ _ Shared01.fact180 Shared01.fact181 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem fact280 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact279 fact276 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact281 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic95 _ _ _ Shared03.fact83 fact280 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact282 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact103 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact283 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact84 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact284 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic60 _ _ Shared01.fact179 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact285 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic92 _ _ _ fact284 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact286 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact102 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact287 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic135 _ _ Shared01.fact183 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem fact288 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic88 _ _ _ Shared03.fact99 fact287 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact289 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic97 _ _ _ Shared01.fact188 Shared01.fact181 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact290 : ZeroDimensionalSpace (sp1) :=
  propLogic88 _ _ _ fact43 fact289 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact291 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic87 _ _ _ Shared03.fact96 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact292 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact95 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact293 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic89 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h671 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h670 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact284 h671
  exact h670
private theorem fact295 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared03.fact77 fact293 fact294 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact296 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact91 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact297 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact92 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact298 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic87 _ _ _ Shared03.fact86 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact299 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic25 _ _ _ Shared03.fact99 fact39 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact300 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic135 _ _ Shared01.fact184 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem fact301 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic25 _ _ _ fact287 fact300 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact302 : TotallyDisconnectedSpace (sp1) :=
  propLogic88 _ _ _ fact299 fact301 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact303 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic12 _ _ Shared03.fact85 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact304 : ¬(DiscreteTopology (sp1)) :=
  propLogic87 _ _ _ fact303 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact305 : ¬(PreconnectedSpace (sp1)) :=
  propLogic8 _ _ _ fact302 fact304 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact306 : CompactSpace (sp1) :=
  propLogic88 _ _ _ Shared03.fact77 fact293 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact307 : T2Space (sp1) :=
  propLogic88 _ _ _ Shared03.fact79 fact279 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact308 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic12 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact309 : ¬(Finite (sp2)) :=
  propLogic61 _ _ _ fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact310 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic135 _ _ Shared00.fact122 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact311 : T1Space (sp2) :=
  propLogic76 _ _ _ fact310 Shared00.fact79 («conditional_rule.sum-t1» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact312 : NormalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic139 _ _ _ _ Shared00.fact121 Shared00.fact123 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact313 : NormalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ _ Shared00.fact75 Shared00.fact78 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact314 : NormalSpace (sp2) :=
  propLogic76 _ _ _ fact312 fact313 («conditional_rule.sum-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact315 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic61 _ _ _ fact104 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact316 : ¬(Countable (sp2)) :=
  propLogic148 _ _ _ _ fact311 fact314 fact315 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp2)))
private theorem fact317 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic76 _ _ _ fact99 Shared00.fact74 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact318 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic76 _ _ _ fact102 Shared00.fact106 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic61 _ _ _ fact105 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact320 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic76 _ _ _ fact108 Shared00.fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact321 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic76 _ _ _ fact147 Shared00.fact89 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact322 : ¬(FirstCountableTopology (sp2)) :=
  propLogic61 _ _ _ fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact323 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic61 _ _ _ fact150 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact324 : ¬(SequentialSpace (sp2)) :=
  propLogic61 _ _ _ fact117 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact325 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic61 _ _ _ fact116 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact326 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic61 _ _ _ fact113 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact327 : SeqCompactSpace (sp2) :=
  propLogic76 _ _ _ fact120 Shared00.fact97 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact328 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ Shared00.fact109 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact329 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogic23 _ _ _ Shared00.fact114 fact328 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
private theorem fact330 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact331 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic65 _ _ _ fact330 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact332 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic17 _ _ _ fact123 fact120 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact333 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic86 _ _ _ fact332 Shared00.fact85 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact334 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic61 _ _ _ fact127 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact335 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic71 _ _ _ Shared00.fact76 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact336 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic61 _ _ _ fact130 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact337 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic76 _ _ _ fact143 Shared00.fact77 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact338 : ZeroDimensionalSpace (sp2) :=
  propLogic76 _ _ _ fact136 Shared00.fact107 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact339 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic22 _ _ _ Shared00.fact114 fact328 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact340 : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ _ Shared00.fact121 fact339 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact341 : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic60 _ _ fact340 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact342 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic61 _ _ _ fact341 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact343 : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic139 _ _ _ _ Shared00.fact121 Shared00.fact123 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact344 : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic122 _ _ _ _ fact343 fact147 fact341 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h3 := h3))
private theorem fact345 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic61 _ _ _ fact344 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact346 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ fact140 Shared00.fact75 fact141 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact347 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic61 _ _ _ fact145 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact348 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic61 _ _ _ fact148 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact349 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic61 _ _ _ fact151 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact350 : ¬(PreconnectedSpace (sp2)) :=
  have _h782 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  have _h783 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact351 : CompactSpace (sp2) :=
  propLogic76 _ _ _ fact140 Shared00.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact352 : T2Space (sp2) :=
  propLogic76 _ _ _ fact123 Shared00.fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact353 : ¬(SecondCountableTopology (sp4)) :=
  propLogic74 _ _ Shared03.fact93 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact354 : ¬(Finite (sp4)) :=
  propLogic12 _ _ fact353 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact355 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic73 _ _ Shared03.fact105 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact356 : ¬(Countable (sp4)) :=
  propLogic12 _ _ fact355 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact357 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic73 _ _ Shared03.fact81 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact358 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic73 _ _ Shared03.fact80 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact359 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic74 _ _ Shared03.fact85 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact360 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic73 _ _ Shared03.fact88 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact361 : ¬(FirstCountableTopology (sp4)) :=
  propLogic73 _ _ Shared03.fact87 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact362 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic74 _ _ Shared03.fact98 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact363 : ¬(SequentialSpace (sp4)) :=
  propLogic73 _ _ Shared03.fact97 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact364 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic150 _ _ _ _ Shared03.fact77 Shared03.fact79 Shared03.fact89 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact365 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic74 _ _ Shared03.fact89 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact366 : SeqCompactSpace (sp4) :=
  propLogic62 _ _ Shared03.fact100 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact367 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h818 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic89 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact368 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic73 _ _ Shared03.fact83 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact369 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic73 _ _ Shared03.fact103 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact370 : T2Space (sp4) :=
  propLogic7 _ _ Shared03.fact79 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact371 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic60 _ _ Shared03.fact103 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact372 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic4 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact373 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic73 _ _ Shared03.fact102 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact374 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h833 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic99 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h836 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic99 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact376 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h840 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic99 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact377 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic12 _ _ fact376 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact378 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic74 _ _ Shared03.fact94 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact379 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic0 _ _ fact360 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp4)))
private theorem fact380 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic73 _ _ Shared03.fact92 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact381 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic73 _ _ Shared03.fact86 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact382 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic89 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact383 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact384 : CompactSpace (sp4) :=
  have _h856 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic7 _ _ Shared03.fact77 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
-- 0000000000011100010000010001: closed-long-ray-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(Finite TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := ⟨fact1, fact4, fact8, fact7, fact10, fact14, fact16, fact9, fact18, fact17, fact2, fact15, fact20, fact0, fact22, fact23, fact24, fact21, fact3, fact28, fact30, fact32, fact35, fact12, fact36, fact38, fact37, fact11⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ClosedLongRayCPlus.Space) = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  Core.mk_realises 142751744 (dec_false fact1) (dec_false fact4) (dec_false fact8) (dec_false fact7) (dec_false fact10) (dec_false fact14) (dec_false fact16) (dec_false fact9) (dec_false fact18) (dec_false fact17) (dec_false fact2) (dec_true fact15) (dec_true fact20) (dec_true fact0) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact21) (dec_false fact3) (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact35) (dec_true fact12) (dec_false fact36) (dec_false fact38) (dec_false fact37) (dec_true fact11)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedLongRayCPlus.Space), inferInstance, ⟨fact5, fact6⟩, realises11⟩
-- 0000000000011100010110010000: closed-ordinal-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space)) := ⟨Shared03.fact94, fact41, Shared03.fact81, Shared03.fact80, Shared03.fact85, Shared03.fact105, Shared03.fact88, Shared03.fact87, Shared03.fact98, Shared03.fact97, Shared03.fact89, Shared03.fact104, Shared03.fact100, Shared03.fact101, Shared03.fact83, Shared03.fact103, Shared03.fact84, Shared03.fact82, Shared03.fact102, Shared03.fact99, fact43, Shared03.fact96, Shared03.fact95, Shared03.fact78, Shared03.fact91, Shared03.fact92, Shared03.fact86, fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow (TopologyByExample.ClosedOrdinalCPlus.Space) = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  Core.mk_realises 10106880 (dec_false Shared03.fact94) (dec_false fact41) (dec_false Shared03.fact81) (dec_false Shared03.fact80) (dec_false Shared03.fact85) (dec_false Shared03.fact105) (dec_false Shared03.fact88) (dec_false Shared03.fact87) (dec_false Shared03.fact98) (dec_false Shared03.fact97) (dec_false Shared03.fact89) (dec_true Shared03.fact104) (dec_true Shared03.fact100) (dec_true Shared03.fact101) (dec_false Shared03.fact83) (dec_false Shared03.fact103) (dec_false Shared03.fact84) (dec_true Shared03.fact82) (dec_false Shared03.fact102) (dec_true Shared03.fact99) (dec_true fact43) (dec_false Shared03.fact96) (dec_false Shared03.fact95) (dec_true Shared03.fact78) (dec_false Shared03.fact91) (dec_false Shared03.fact92) (dec_false Shared03.fact86) (dec_false fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedOrdinalCPlus.Space), inferInstance, ⟨Shared03.fact77, Shared03.fact79⟩, realises12⟩
-- 0000000011111100110000000111: compact-supercontinuum-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(Finite TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Countable TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) := ⟨Shared03.fact125, Shared03.fact119, Shared03.fact111, Shared03.fact110, Shared03.fact140, Shared03.fact118, Shared03.fact120, Shared03.fact132, Shared03.fact116, Shared03.fact121, Shared03.fact122, Shared03.fact117, Shared03.fact145, Shared03.fact136, Shared03.fact115, Shared03.fact142, Shared03.fact112, Shared03.fact113, Shared03.fact137, Shared03.fact144, Shared03.fact143, Shared03.fact130, Shared03.fact131, Shared03.fact139, Shared03.fact127, Shared03.fact106, Shared03.fact107, Shared03.fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow (TopologyByExample.CompactSupercontinuumStar.Space) = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  Core.mk_realises 235093760 (dec_false Shared03.fact125) (dec_false Shared03.fact119) (dec_false Shared03.fact111) (dec_false Shared03.fact110) (dec_false Shared03.fact140) (dec_false Shared03.fact118) (dec_false Shared03.fact120) (dec_false Shared03.fact132) (dec_true Shared03.fact116) (dec_true Shared03.fact121) (dec_true Shared03.fact122) (dec_true Shared03.fact117) (dec_true Shared03.fact145) (dec_true Shared03.fact136) (dec_false Shared03.fact115) (dec_false Shared03.fact142) (dec_true Shared03.fact112) (dec_true Shared03.fact113) (dec_false Shared03.fact137) (dec_false Shared03.fact144) (dec_false Shared03.fact143) (dec_false Shared03.fact130) (dec_false Shared03.fact131) (dec_false Shared03.fact139) (dec_false Shared03.fact127) (dec_true Shared03.fact106) (dec_true Shared03.fact107) (dec_true Shared03.fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactSupercontinuumStar.Space), inferInstance, ⟨Shared03.fact108, Shared03.fact109⟩, realises13⟩
-- 0000000000001100000010000000: product(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact47, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact61, fact62, fact63, fact60, fact64, fact65, fact68, fact69, fact70, fact73, fact74, fact76, fact78, fact81, fact84, fact85, fact86, fact87, fact88, fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  Core.mk_realises 1060864 (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact60) (dec_true fact64) (dec_true fact65) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_true fact78) (dec_false fact81) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact92, fact67⟩, realises45⟩
-- 0011011000001100000010000000: product(cantor-set, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact95, fact96, fact100, fact103, fact106, fact109, fact110, fact112, fact115, fact118, fact119, fact114, fact121, fact122, fact125, fact126, fact128, fact129, fact131, fact132, fact137, fact138, fact139, fact142, fact146, fact149, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  Core.mk_realises 1060972 (dec_false fact95) (dec_false fact96) (dec_true fact100) (dec_true fact103) (dec_false fact106) (dec_true fact109) (dec_true fact110) (dec_false fact112) (dec_false fact115) (dec_false fact118) (dec_false fact119) (dec_false fact114) (dec_true fact121) (dec_true fact122) (dec_false fact125) (dec_false fact126) (dec_false fact128) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact142) (dec_false fact146) (dec_false fact149) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact154, fact124⟩, realises46⟩
-- 0011011000001100000000000001: product(helly-space, uniform-cone(compact-franklin-rajagopalan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), @OrderTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (PreconnectedSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact156, fact157, fact159, fact161, fact162, fact164, fact165, fact167, fact170, fact172, fact174, fact169, fact176, fact177, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  Core.mk_realises 134230124 (dec_false fact156) (dec_false fact157) (dec_true fact159) (dec_true fact161) (dec_false fact162) (dec_true fact164) (dec_true fact165) (dec_false fact167) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_false fact169) (dec_true fact176) (dec_true fact177) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), inferInstance, ⟨fact197, fact179⟩, realises69⟩
-- 0000000000011100010010010000: sum(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact198, fact200, fact201, fact202, fact203, fact199, fact204, fact205, fact206, fact207, fact208, fact211, fact212, fact213, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  Core.mk_realises 9582592 (dec_false fact198) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact199) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact211) (dec_true fact212) (dec_true fact213) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact230, fact231⟩, realises92⟩
-- 0000000000011100000000000000: sum(closed-ordinal-c-plus, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact232, fact234, fact235, fact236, fact237, fact233, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact233) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact260, fact261⟩, realises106⟩
-- 0000000000011100000110000000: sum(closed-ordinal-c-plus, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact262, fact264, fact265, fact266, fact267, fact263, fact268, fact269, fact270, fact271, fact272, fact275, fact277, fact278, fact281, fact282, fact283, fact285, fact286, fact288, fact290, fact291, fact292, fact295, fact296, fact297, fact298, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  Core.mk_realises 1587200 (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact263) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact275) (dec_true fact277) (dec_true fact278) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact285) (dec_false fact286) (dec_true fact288) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact306, fact307⟩, realises107⟩
-- 0011011000001100000110000000: sum(compact-franklin-rajagopalan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(Finite ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact309, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact331, fact333, fact315, fact334, fact335, fact336, fact337, fact338, fact342, fact345, fact346, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  Core.mk_realises 1585260 (dec_false fact309) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_true fact331) (dec_false fact333) (dec_false fact315) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_false fact342) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact351, fact352⟩, realises109⟩
-- 0000000000001100000000000001: uniform-cone(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) := ⟨fact354, fact356, fact357, fact358, fact359, fact355, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact372, fact371, fact373, fact374, fact375, fact377, fact376, fact378, fact379, fact380, fact381, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  Core.mk_realises 134230016 (dec_false fact354) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact355) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact372) (dec_false fact371) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact377) (dec_false fact376) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact384, fact370⟩, realises153⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
