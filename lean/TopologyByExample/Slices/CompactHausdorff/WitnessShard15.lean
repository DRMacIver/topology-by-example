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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FiniteRealIntervalSums
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedExamples
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ConvexLocalArcs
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp2 := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)
private noncomputable abbrev sp3 := (TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)
private noncomputable abbrev sp4 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) × (Circle × Circle)
private noncomputable abbrev sp6 := (TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp7 := (TopologyByExample.DoubleArrow) ⊕ (unitInterval)
private noncomputable abbrev sp8 := (Circle × Circle) ⊕ (Circle × Circle)
private noncomputable abbrev sp9 := unitInterval ⊕ unitInterval
private theorem fact0 : ¬(Finite (sp4)) :=
  propLogic96 _ _ _ Shared02.fact82 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact1 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact93 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact2 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact3 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared02.fact69 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic96 _ _ _ Shared02.fact68 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact73 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact6 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared02.fact76 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact7 : ¬(FirstCountableTopology (sp4)) :=
  propLogic96 _ _ _ Shared02.fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact8 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact86 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact9 : ¬(SequentialSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact85 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact10 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact77 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact11 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact12 : TopologyByExample.RadialSpace unitInterval := by
  first
  | infer_instance
  |
    have h25 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.RadialSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace unitInterval)
    have h24 : TopologyByExample.RadialSpace unitInterval := propLogic3 (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.RadialSpace unitInterval) fact11 h25
    exact h24
private theorem fact13 : TopologyByExample.RadialSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact92 fact12 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact14 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
private theorem fact15 : CountablyCompactSpace unitInterval :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact16 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h31 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h28 : SeqCompactSpace unitInterval := propLogic37 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact11 fact15 h31
    exact h28
private theorem fact17 : SeqCompactSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact88 fact16 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact18 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic117 _ _ _ Shared02.fact89 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h38 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * - 
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h37 : CompletelyNormalSpace unitInterval := propLogic6 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact11 h38
    exact h37
private theorem fact20 : ¬(TopologyByExample.ContainsBetaNat unitInterval) :=
  propLogic20 _ _ fact19 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (unitInterval)))
private theorem fact21 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic101 _ _ _ Shared02.fact71 fact20 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact22 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact91 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact23 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact72 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact24 : CompletelyNormalSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact70 fact19 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact25 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact90 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact26 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
private theorem fact28 : ¬(DiscreteTopology unitInterval) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
private theorem fact29 : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogic32 _ _ _ fact26 fact28 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
private theorem fact30 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic94 _ _ _ fact29 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact31 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem fact32 : T2Space unitInterval :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem fact33 : T1Space unitInterval :=
  propLogic6 _ _ fact32 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
private theorem fact34 : T0Space unitInterval :=
  propLogic6 _ _ fact33 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
private theorem fact35 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
private theorem fact36 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
private theorem fact37 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
private theorem fact38 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic27 _ _ _ fact34 fact37 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
private theorem fact39 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic94 _ _ _ fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact40 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic96 _ _ _ Shared02.fact84 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact41 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact83 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact42 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h74 : (((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h73 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic146 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace unitInterval) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact65 fact14 Shared02.fact66 fact11 h74
    exact h73
private theorem fact43 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact79 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact44 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact80 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact45 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared02.fact74 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact46 : ¬(PreconnectedSpace (sp4)) :=
  have _h82 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h83 : Nonempty unitInterval := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact47 : CompactSpace (sp4) :=
  propLogic98 _ _ _ Shared02.fact65 fact14 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact48 : T2Space (sp4) :=
  propLogic98 _ _ _ Shared02.fact67 fact32 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (unitInterval)))
private theorem fact49 : ¬(SecondCountableTopology (sp1)) :=
  propLogic96 _ _ _ Shared00.fact69 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact50 : ¬(SecondCountableTopology (sp0)) :=
  propLogic47 _ _ fact49 («conditional_rule.uniform-cone-second-countable-reflection» (X := (sp1)))
private theorem fact51 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact52 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact286 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact53 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic58 _ _ fact52 («conditional_rule.uniform-cone-separable» (X := (sp1)))
private theorem fact54 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact55 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact263 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact56 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic58 _ _ fact55 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (sp1)))
private theorem fact57 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic96 _ _ _ Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact58 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic58 _ _ fact57 («conditional_rule.uniform-cone-weight-at-most-c» (X := (sp1)))
private theorem fact59 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact60 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic47 _ _ fact59 («conditional_rule.uniform-cone-metrizable-reflection» (X := (sp1)))
private theorem fact61 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact276 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact62 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic58 _ _ fact61 («conditional_rule.uniform-cone-countable-chain-condition» (X := (sp1)))
private theorem fact63 : ¬(FirstCountableTopology (sp1)) :=
  propLogic96 _ _ _ Shared03.fact267 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact64 : ¬(FirstCountableTopology (sp0)) :=
  propLogic58 _ _ fact63 («conditional_rule.uniform-cone-first-countable» (X := (sp1)))
private theorem fact65 : TopologyByExample.CorsonCompactSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact259 Shared02.fact273 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact66 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic54 _ _ fact65 («conditional_rule.uniform-cone-corson-compact» (X := (sp1)))
private theorem fact67 : FrechetUrysohnSpace (sp0) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact68 : SequentialSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact279 Shared02.fact288 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact69 : SequentialSpace (sp0) :=
  propLogic54 _ _ fact68 («conditional_rule.uniform-cone-sequential» (X := (sp1)))
private theorem fact70 : CompactSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact260 Shared02.fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact71 : T2Space (sp1) :=
  propLogic98 _ _ _ Shared03.fact261 Shared02.fact276 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact72 : TopologyByExample.CountablyTightSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact280 Shared02.fact289 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact73 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic78 _ _ _ _ fact70 fact71 fact72 («conditional_rule.uniform-cone-countable-tightness» (X := (sp1)))
private theorem fact74 : TopologyByExample.RadialSpace (sp0) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact75 : SeqCompactSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact272 Shared02.fact306 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact76 : SeqCompactSpace (sp0) :=
  propLogic54 _ _ fact75 («conditional_rule.uniform-cone-sequentially-compact» (X := (sp1)))
private theorem fact77 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have h147 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h147
  have _h146 : Nonempty (sp1) := inferInstance
  propLogic57 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic101 _ _ _ Shared03.fact349 Shared02.fact283 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact79 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic58 _ _ fact78 («conditional_rule.uniform-cone-contains-beta-nat» (X := (sp1)))
private theorem fact80 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact268 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact81 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic58 _ _ fact80 («conditional_rule.uniform-cone-perfectly-normal» (X := (sp1)))
private theorem fact82 : T2Space (sp0) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (sp1)))
private theorem fact83 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic70 _ _ fact80 («conditional_rule.uniform-cone-not-completely-normal» (X := (sp1)))
private theorem fact84 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic1 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact85 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic96 _ _ _ Shared03.fact287 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact86 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic58 _ _ fact85 («conditional_rule.uniform-cone-hereditarily-separable» (X := (sp1)))
private theorem fact87 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have h169 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h169
  have _h168 : Nonempty (sp1) := inferInstance
  propLogic103 _ («conditional_rule.uniform-cone-not-scattered» (X := (sp1)))
private theorem fact88 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h173 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h173
  have _h172 : Nonempty (sp1) := inferInstance
  propLogic103 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (sp1)))
private theorem fact89 : ¬(TopologyByExample.FSpace (sp0)) :=
  have h178 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h178
  have _h177 : Nonempty (sp1) := inferInstance
  propLogic103 _ («conditional_rule.uniform-cone-not-f-space» (X := (sp1)))
private theorem fact90 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic5 _ _ fact89 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp0)))
private theorem fact91 : ¬(Finite (sp1)) :=
  propLogic96 _ _ _ Shared00.fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact92 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic47 _ _ fact91 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (sp1)))
private theorem fact93 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact82 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact94 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic47 _ _ fact93 («conditional_rule.uniform-cone-dyadic-reflection» (X := (sp1)))
private theorem fact95 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact294 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact96 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic58 _ _ fact95 («conditional_rule.uniform-cone-eberlein-compact» (X := (sp1)))
private theorem fact97 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic57 _ («conditional_rule.uniform-cone-path-connected» (X := (sp1)))
private theorem fact98 : PreconnectedSpace (sp0) :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact99 : CompactSpace (sp0) :=
  have h199 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h199
  have _h198 : Nonempty (sp1) := inferInstance
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (sp1)))
private theorem fact100 : ¬(SecondCountableTopology (sp5)) :=
  have h204 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h204
  have h205 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h205
  have _h203 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared00.fact69 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact101 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact100 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact102 : ¬(Countable (sp5)) :=
  have _h209 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h211 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h211
  have h212 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h212
  have _h210 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact76 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact103 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h215 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h217 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h217
  have h218 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h218
  have _h216 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared03.fact263 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact104 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h221 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h223 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h223
  have h224 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h224
  have _h222 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared03.fact262 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact105 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h227 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h229 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h229
  have h230 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h230
  have _h228 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact91 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact106 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have h234 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h234
  have h235 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h235
  have _h233 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared03.fact286 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact107 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h239 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h239
  have h240 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h240
  have _h238 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared03.fact276 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact108 : ¬(FirstCountableTopology (sp5)) :=
  have h244 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h244
  have h245 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h245
  have _h243 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared03.fact267 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact109 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact259 Shared00.fact231 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact110 : FrechetUrysohnSpace (sp5) :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact111 : SequentialSpace (sp5) :=
  propLogic192 _ _ _ _ _ _ _ _ _ Shared03.fact279 Shared00.fact228 Shared00.fact267 Shared00.fact258 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact112 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic89 _ _ _ _ _ _ _ Shared03.fact260 Shared03.fact261 Shared03.fact280 Shared00.fact240 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact113 : TopologyByExample.RadialSpace (sp5) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact114 : SeqCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact272 Shared00.fact264 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact115 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h260 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h262 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h262
  have h263 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h263
  have _h261 : Nonempty (Circle × Circle) := inferInstance
  propLogic114 _ _ _ Shared00.fact86 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact116 : T2Space (sp5) :=
  propLogic55 _ _ _ Shared03.fact261 Shared00.fact267 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact117 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic28 _ _ _ fact116 fact114 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact118 : ¬(PerfectlyNormalSpace (sp5)) :=
  have h271 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h271
  have h272 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h272
  have _h270 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared03.fact268 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact119 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic168 _ _ _ _ _ _ _ _ _ Shared03.fact268 Shared00.fact266 Shared00.fact258 Shared00.fact243 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact120 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic1 _ _ _ fact116 fact119 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact121 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h279 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h281 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h281
  have h282 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h282
  have _h280 : Nonempty (Circle × Circle) := inferInstance
  propLogic159 _ _ _ Shared03.fact287 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (Circle × Circle)) :=
  have _h286 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h287 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic53 _ _ Shared01.fact75 («conditional_rule.product-scattered» (X := (Circle)) (Y := (Circle)))
private theorem fact123 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h289 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h291 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h291
  have h292 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h292
  have _h290 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ fact122 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h295 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h297 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h297
  have h298 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h298
  have _h296 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared00.fact272 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact125 : ¬(ExtremallyDisconnected (sp5)) :=
  have h302 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h302
  have h303 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h303
  have _h301 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared00.fact85 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact126 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h306 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h308 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h308
  have h309 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h309
  have _h307 : Nonempty (Circle × Circle) := inferInstance
  propLogic159 _ _ _ Shared00.fact87 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact127 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h312 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h314 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h314
  have h315 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h315
  have _h313 : Nonempty (Circle × Circle) := inferInstance
  propLogic169 _ _ _ _ _ Shared03.fact260 Shared03.fact289 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact128 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h318 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h320 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h320
  have h321 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h321
  have _h319 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact129 : TopologyByExample.EberleinCompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact258 Shared00.fact246 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact130 : ¬(PreconnectedSpace (sp5)) :=
  have _h326 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h328 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h328
  have h329 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h329
  have _h327 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared00.fact71 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact131 : CompactSpace (sp5) :=
  propLogic55 _ _ _ Shared03.fact260 Shared00.fact228 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact132 : ¬(Finite (sp6)) :=
  propLogic92 _ _ _ Shared00.fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact133 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact286 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact134 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact135 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared03.fact263 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact136 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic92 _ _ _ Shared03.fact262 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact138 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared03.fact276 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact139 : ¬(FirstCountableTopology (sp6)) :=
  propLogic92 _ _ _ Shared03.fact267 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact140 : FrechetUrysohnSpace (Circle × Circle) :=
  propLogic3 _ _ Shared00.fact258 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle × Circle)))
private theorem fact141 : FrechetUrysohnSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact278 fact140 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact142 : SequentialSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact279 Shared00.fact262 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact143 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact280 Shared00.fact240 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact144 : TopologyByExample.RadialSpace (Circle × Circle) :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle × Circle)))
private theorem fact145 : TopologyByExample.RadialSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact285 fact144 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact146 : SeqCompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact272 Shared00.fact264 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact147 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic114 _ _ _ Shared00.fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact148 : ¬(TopologyByExample.ContainsBetaNat (Circle × Circle)) :=
  propLogic28 _ _ _ Shared00.fact267 Shared00.fact264 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (Circle × Circle)))
private theorem fact149 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic115 _ _ _ Shared03.fact349 fact148 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact150 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact268 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact151 : TopologicalSpace.MetrizableSpace (Circle × Circle) :=
  propLogic45 _ _ Shared01.fact40 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact152 : TopologyByExample.HereditarilyParacompactSpace (Circle × Circle) :=
  propLogic6 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle × Circle)))
private theorem fact153 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact297 fact152 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact154 : PerfectlyNormalSpace (Circle × Circle) :=
  propLogic193 _ _ _ _ _ Shared01.fact39 Shared01.fact41 Shared01.fact44 Shared01.fact39 Shared01.fact41 Shared01.fact44 Shared01.fact59 («conditional_rule.product-compact-perfectly-normal-second-countable-first» (X := (Circle)) (Y := (Circle)))
private theorem fact155 : CompletelyNormalSpace (Circle × Circle) :=
  propLogic6 _ _ fact154 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle × Circle)))
private theorem fact156 : CompletelyNormalSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact348 fact155 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact157 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic92 _ _ _ Shared03.fact287 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic87 _ _ _ fact122 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic87 _ _ _ Shared00.fact272 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact160 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic92 _ _ _ Shared00.fact85 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact161 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact87 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact162 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared03.fact260 Shared00.fact228 Shared03.fact289 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact163 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact164 : TopologyByExample.EberleinCompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact258 Shared00.fact246 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact165 : TopologyByExample.CorsonCompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact259 Shared00.fact231 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact166 : ¬(PreconnectedSpace (sp6)) :=
  have _h402 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have h404 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h404
  have h405 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h405
  have _h403 : Nonempty (Circle × Circle) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact167 : CompactSpace (sp6) :=
  propLogic113 _ _ _ Shared03.fact260 Shared00.fact228 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact168 : T2Space (sp6) :=
  propLogic113 _ _ _ Shared03.fact261 Shared00.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact169 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact170 : FrechetUrysohnSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact278 Shared02.fact287 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact171 : TopologyByExample.RadialSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact285 Shared02.fact305 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact172 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic117 _ _ _ Shared00.fact86 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact173 : TopologyByExample.HereditarilyParacompactSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact297 Shared02.fact275 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact174 : CompletelyNormalSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact348 Shared02.fact277 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact175 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic94 _ _ _ Shared02.fact291 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact176 : ZeroDimensionalSpace (sp1) :=
  propLogic98 _ _ _ Shared03.fact299 Shared02.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact177 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic96 _ _ _ Shared00.fact85 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact178 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact87 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact179 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ Shared03.fact260 Shared02.fact274 Shared03.fact289 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact180 : ¬(PreconnectedSpace (sp1)) :=
  have _h434 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h435 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact181 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) := TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
private theorem fact182 : ¬(SecondCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact183 : ¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact184 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
private theorem fact185 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact186 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic4 _ _ fact185 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h1 := h1))
private theorem fact187 : ¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact188 : ¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact189 : ¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact190 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ fact189 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact191 : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
private theorem fact192 : T2Space TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact193 : CompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact194 : WeaklyLocallyCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact195 : RegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic18 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact196 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact195 fact181 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact197 : ∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact198 : ¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic7 _ _ _ _ fact193 fact192 fact185 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact199 : ¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic66 _ _ _ _ _ fact193 fact192 fact197 fact185 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact200 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact201 : ¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact202 : ¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic66 _ _ _ _ _ fact193 fact192 fact197 fact185 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h4 := h4))
private theorem fact203 : ¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact184 fact192 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact204 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic48 _ _ _ fact191 fact183 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact205 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic1 _ _ _ fact192 fact188 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact206 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact207 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic11 _ _ _ _ fact193 fact192 fact203 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact208 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space := TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
private theorem fact209 : ¬(IndiscreteTopology TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact210 : ¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic10 _ _ _ fact208 fact209 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact211 : ¬(Subsingleton TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact212 : ¬(PreirreducibleSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic19 _ _ _ fact192 fact211 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact213 : ¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact208 fact212 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact214 : TopologyByExample.RealcompactSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic14 _ _ _ fact193 fact192 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact215 : CompletelyRegularSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
  propLogic6 _ _ fact214 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact216 : ¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic26 _ _ _ _ fact215 fact192 fact204 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := by
  have h502 : (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.TychonoffCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)
  have h501 : ¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) := propLogic4 (CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder) fact188 h502
  exact h501
private theorem fact218 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic12 _ _ _ fact197 fact190 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)) (h2 := h2))
private theorem fact219 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
  propLogic5 _ _ fact199 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TychonoffCubeTwoToC.Space)))
private theorem fact220 : ¬(SecondCountableTopology (sp3)) :=
  have h510 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h510
  have h511 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h511
  have _h509 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared02.fact280 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact221 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact222 : ¬(Countable (sp3)) :=
  have _h515 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h517 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h517
  have h518 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h518
  have _h516 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact286 («conditional_rule.product-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact223 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic55 _ _ _ Shared02.fact272 Shared00.fact227 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact224 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic55 _ _ _ Shared02.fact307 Shared00.fact269 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact225 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h525 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h527 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h527
  have h528 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h528
  have _h526 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact302 («conditional_rule.product-metrizable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact226 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have h532 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h532
  have h533 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h533
  have _h531 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared02.fact285 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact227 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h537 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h537
  have h538 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h538
  have _h536 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared02.fact284 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact228 : ¬(FirstCountableTopology (sp3)) :=
  have h542 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h542
  have h543 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h543
  have _h541 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared02.fact279 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact229 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact273 Shared00.fact231 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact230 : FrechetUrysohnSpace (sp3) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp3)))
private theorem fact231 : SequentialSpace (sp3) :=
  propLogic192 _ _ _ _ _ _ _ _ _ Shared02.fact288 Shared00.fact228 Shared00.fact267 Shared00.fact258 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact232 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic89 _ _ _ _ _ _ _ Shared02.fact274 Shared02.fact276 Shared02.fact289 Shared00.fact240 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact233 : TopologyByExample.RadialSpace (sp3) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact234 : SeqCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact306 Shared00.fact264 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact235 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h558 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h560 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h560
  have h561 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h561
  have _h559 : Nonempty (Circle × Circle) := inferInstance
  propLogic114 _ _ _ Shared02.fact300 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact236 : T2Space (sp3) :=
  propLogic55 _ _ _ Shared02.fact276 Shared00.fact267 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact237 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic28 _ _ _ fact236 fact234 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact238 : ¬(PerfectlyNormalSpace (sp3)) :=
  have h569 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h569
  have h570 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h570
  have _h568 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared02.fact304 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact239 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic168 _ _ _ _ _ _ _ _ _ Shared02.fact304 Shared00.fact266 Shared00.fact258 Shared00.fact243 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact240 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic1 _ _ _ fact236 fact239 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact241 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h577 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h579 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h579
  have h580 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h580
  have _h578 : Nonempty (Circle × Circle) := inferInstance
  propLogic159 _ _ _ Shared02.fact301 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact242 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h583 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h585 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h585
  have h586 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h586
  have _h584 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact291 («conditional_rule.product-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h589 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h591 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h591
  have h592 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h592
  have _h590 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared00.fact272 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact244 : ¬(ExtremallyDisconnected (sp3)) :=
  have h596 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h596
  have h597 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h597
  have _h595 : Nonempty (Circle × Circle) := inferInstance
  propLogic70 _ _ Shared02.fact296 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h600 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h602 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h602
  have h603 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h603
  have _h601 : Nonempty (Circle × Circle) := inferInstance
  propLogic159 _ _ _ Shared02.fact298 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact246 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h606 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h608 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h608
  have h609 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h609
  have _h607 : Nonempty (Circle × Circle) := inferInstance
  propLogic169 _ _ _ _ _ Shared02.fact274 Shared02.fact303 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h612 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h614 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h614
  have h615 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h615
  have _h613 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact293 («conditional_rule.product-dyadic» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact248 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h618 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h620 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h620
  have h621 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h621
  have _h619 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact294 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact249 : ¬(PreconnectedSpace (sp3)) :=
  have _h624 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  have h626 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h626
  have h627 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h627
  have _h625 : Nonempty (Circle × Circle) := inferInstance
  propLogic92 _ _ _ Shared02.fact282 («conditional_rule.product-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact250 : CompactSpace (sp3) :=
  propLogic55 _ _ _ Shared02.fact274 Shared00.fact228 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact194 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(Finite (sp2)) :=
  propLogic96 _ _ _ fact251 («conditional_rule.sum-finite» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact253 : ¬(TopologyByExample.HasCountableDispersionSet (Circle × Circle)) := TopologyByExample.PolishSpaces.torus_not_hasCountableDispersionSet
private theorem fact254 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic87 _ _ _ fact253 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(TopologyByExample.HasCountableDispersionSet (sp2)) :=
  propLogic96 _ _ _ fact254 («conditional_rule.sum-has-countable-dispersion-set» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact256 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact255 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (sp2)))
private theorem fact257 : Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ≤ Cardinal.continuum :=
  propLogic113 _ _ _ Shared02.fact173 Shared00.fact227 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact258 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ fact257 Shared00.fact227 («conditional_rule.sum-cardinality-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact259 : TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact214 Shared00.fact269 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact260 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic98 _ _ _ fact259 Shared00.fact269 («conditional_rule.sum-weight-at-most-c» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact181 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic96 _ _ _ fact261 («conditional_rule.sum-metrizable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact263 : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact179 Shared00.fact236 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact264 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic98 _ _ _ fact263 Shared00.fact236 («conditional_rule.sum-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact265 : ∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic113 _ _ _ Shared02.fact184 Shared00.fact237 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact266 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ _ fact265 Shared00.fact237 («conditional_rule.sum-countable-chain-condition» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact267 : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact189 Shared00.fact258 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact268 : FirstCountableTopology (sp2) :=
  propLogic98 _ _ _ fact267 Shared00.fact258 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact269 : FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact197 fact140 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact270 : FrechetUrysohnSpace (sp2) :=
  propLogic98 _ _ _ fact269 fact140 («conditional_rule.sum-frechet-urysohn» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact271 : SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact199 Shared00.fact262 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact272 : SequentialSpace (sp2) :=
  propLogic98 _ _ _ fact271 Shared00.fact262 («conditional_rule.sum-sequential» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact273 : TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact186 Shared00.fact240 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact274 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic98 _ _ _ fact273 Shared00.fact240 («conditional_rule.sum-countable-tightness» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact275 : TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact209 fact144 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact276 : TopologyByExample.RadialSpace (sp2) :=
  propLogic98 _ _ _ fact275 fact144 («conditional_rule.sum-radial» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact277 : SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact213 Shared00.fact264 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact278 : SeqCompactSpace (sp2) :=
  propLogic98 _ _ _ fact277 Shared00.fact264 («conditional_rule.sum-sequentially-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact279 : TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic114 _ _ _ Shared02.fact201 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact280 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic117 _ _ _ fact279 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact281 : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic115 _ _ _ Shared02.fact178 fact148 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact282 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic101 _ _ _ fact281 fact148 («conditional_rule.sum-contains-beta-nat» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact283 : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact208 fact154 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact284 : PerfectlyNormalSpace (sp2) :=
  propLogic98 _ _ _ fact283 fact154 («conditional_rule.sum-perfectly-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact285 : TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact203 fact152 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact286 : TopologyByExample.HereditarilyParacompactSpace (sp2) :=
  propLogic98 _ _ _ fact285 fact152 («conditional_rule.sum-hereditarily-paracompact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact287 : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact177 fact155 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact288 : CompletelyNormalSpace (sp2) :=
  propLogic98 _ _ _ fact287 fact155 («conditional_rule.sum-completely-normal» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact289 : TopologyByExample.HereditarilySeparableSpace (Circle × Circle) :=
  propLogic194 _ _ _ Shared01.fact60 Shared01.fact59 («conditional_rule.product-hereditarily-separable-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact290 : TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact185 fact289 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact291 : TopologyByExample.HereditarilySeparableSpace (sp2) :=
  propLogic98 _ _ _ fact290 fact289 («conditional_rule.sum-hereditarily-separable» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact292 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact212 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact293 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic96 _ _ _ fact292 («conditional_rule.sum-scattered» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact294 : ¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic87 _ _ _ Shared00.fact272 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic96 _ _ _ fact294 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact296 : ¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact196 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact297 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic96 _ _ _ fact296 («conditional_rule.sum-extremally-disconnected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact298 : ¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact195 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact299 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic96 _ _ _ fact298 («conditional_rule.sum-f-space» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact300 : CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact175 Shared00.fact228 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact301 : ¬(∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder) :=
  have _h732 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h733 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic195 _ _ _ Shared01.fact39 Shared01.fact72 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact302 : ¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared02.fact175 Shared00.fact228 fact301 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact303 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic137 _ _ _ _ _ fact300 Shared00.fact228 fact302 («conditional_rule.sum-linearly-orderable-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact304 : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact190 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact305 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic96 _ _ _ fact304 («conditional_rule.sum-dyadic» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact306 : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact191 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact307 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact306 («conditional_rule.sum-eberlein-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact308 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) :=
  propLogic92 _ _ _ Shared02.fact182 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact309 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact308 («conditional_rule.sum-corson-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact310 : ¬(PreconnectedSpace (sp2)) :=
  have h752 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h752
  have h753 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h753
  have h751 : Nonempty (Circle × Circle) := inferInstance
  let : Nonempty (Circle × Circle) := h751
  have _h750 : Nonempty ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) := inferInstance
  have h755 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h755
  have h756 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h756
  have _h754 : Nonempty (Circle × Circle) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact311 : CompactSpace (sp2) :=
  propLogic98 _ _ _ fact300 Shared00.fact228 («conditional_rule.sum-compact» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact312 : T2Space ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) :=
  propLogic113 _ _ _ Shared02.fact193 Shared00.fact267 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (Circle × Circle)))
private theorem fact313 : T2Space (sp2) :=
  propLogic98 _ _ _ fact312 Shared00.fact267 («conditional_rule.sum-t2» (X := ((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle))) (Y := (Circle × Circle)))
private theorem fact314 : ¬(Finite (sp7)) :=
  propLogic96 _ _ _ Shared02.fact194 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact315 : T1Space (sp7) :=
  propLogic98 _ _ _ Shared02.fact198 fact33 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact316 : LocallyPathConnectedSpace unitInterval :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
private theorem fact317 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic24 _ _ _ fact316 fact28 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
private theorem fact318 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  propLogic94 _ _ _ fact317 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact319 : ¬(Countable (sp7)) :=
  propLogic33 _ _ _ fact315 fact318 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp7)))
private theorem fact320 : FirstCountableTopology unitInterval :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
private theorem fact321 : Cardinal.mk unitInterval ≤ Cardinal.continuum :=
  propLogic44 _ _ _ _ fact14 fact32 fact320 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (unitInterval)))
private theorem fact322 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared02.fact173 fact321 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact323 : TopologyByExample.SigmaLocallyFiniteBase unitInterval :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (unitInterval)))
private theorem fact324 : SecondCountableTopology unitInterval :=
  propLogic14 _ _ _ fact15 fact323 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (unitInterval)))
private theorem fact325 : TopologyByExample.WeightAtMostContinuum unitInterval :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (unitInterval)))
private theorem fact326 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic98 _ _ _ Shared02.fact214 fact325 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact327 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact181 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact328 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (unitInterval)))
private theorem fact329 : TopologicalSpace.SeparableSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact179 fact328 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact330 : TopologyByExample.DyadicSpace unitInterval :=
  propLogic14 _ _ _ fact14 fact31 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (unitInterval)))
private theorem fact331 : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (unitInterval)))
private theorem fact332 : ∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ _ Shared02.fact184 fact331 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact333 : FirstCountableTopology (sp7) :=
  propLogic98 _ _ _ Shared02.fact189 fact320 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact334 : FrechetUrysohnSpace unitInterval :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (unitInterval)))
private theorem fact335 : FrechetUrysohnSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact197 fact334 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact336 : SequentialSpace unitInterval :=
  propLogic3 _ _ fact334 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (unitInterval)))
private theorem fact337 : SequentialSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact199 fact336 («conditional_rule.sum-sequential» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact338 : TopologyByExample.HereditarilySeparableSpace unitInterval :=
  propLogic6 _ _ fact324 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (unitInterval)))
private theorem fact339 : TopologyByExample.CountablyTightSpace unitInterval :=
  propLogic6 _ _ fact338 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (unitInterval)))
private theorem fact340 : TopologyByExample.CountablyTightSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact186 fact339 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact341 : TopologyByExample.RadialSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact209 fact12 («conditional_rule.sum-radial» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact342 : SeqCompactSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact213 fact16 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact343 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic117 _ _ _ Shared02.fact201 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact344 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic101 _ _ _ Shared02.fact178 fact20 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact345 : PerfectlyNormalSpace unitInterval :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
private theorem fact346 : PerfectlyNormalSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact208 fact345 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact347 : TopologyByExample.HereditarilyParacompactSpace unitInterval :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (unitInterval)))
private theorem fact348 : TopologyByExample.HereditarilyParacompactSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact203 fact347 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact349 : CompletelyNormalSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact177 fact19 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact350 : TopologyByExample.HereditarilySeparableSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact185 fact338 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact351 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact212 («conditional_rule.sum-scattered» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact352 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic94 _ _ _ fact38 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact353 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic96 _ _ _ Shared02.fact196 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact354 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact195 («conditional_rule.sum-f-space» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h847 : (((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.DoubleArrow
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.DoubleArrow) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h846 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic146 (CompactSpace TopologyByExample.DoubleArrow) (CompactSpace unitInterval) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) Shared02.fact175 fact14 Shared02.fact176 fact11 h847
    exact h846
private theorem fact356 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact190 («conditional_rule.sum-dyadic» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact357 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact191 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact358 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact182 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact359 : ¬(LocallyConnectedSpace (sp7)) :=
  propLogic96 _ _ _ Shared02.fact206 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(PreconnectedSpace (sp7)) := by
  have h857 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (PreconnectedSpace (sp7)) → (LocallyConnectedSpace (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : PreconnectedSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp7))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp7))
  have h854 : ¬(PreconnectedSpace (sp7)) := propLogic13 (PreconnectedSpace (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (LocallyConnectedSpace (sp7)) fact355 fact359 h857
  exact h854
private theorem fact361 : CompactSpace (sp7) :=
  propLogic98 _ _ _ Shared02.fact175 fact14 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact362 : T2Space (sp7) :=
  propLogic98 _ _ _ Shared02.fact193 fact32 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (unitInterval)))
private theorem fact363 : ¬(Countable (Circle × Circle)) :=
  have _h865 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h866 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic53 _ _ Shared01.fact54 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact364 : ¬(Finite (Circle × Circle)) :=
  propLogic4 _ _ fact363 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Circle × Circle)))
private theorem fact365 : ¬(Finite (sp8)) :=
  propLogic180 _ _ fact364 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact366 : ¬(TopologyByExample.HasCountableDispersionSet (sp8)) :=
  propLogic180 _ _ fact253 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact367 : ¬(Countable (sp8)) :=
  propLogic5 _ _ fact366 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (sp8)))
private theorem fact368 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic196 _ _ Shared00.fact227 Shared00.fact227 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact369 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic196 _ _ Shared00.fact269 Shared00.fact269 («conditional_rule.sum-weight-at-most-c» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact370 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic196 _ _ fact151 fact151 («conditional_rule.sum-metrizable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact371 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic196 _ _ Shared00.fact236 Shared00.fact236 («conditional_rule.sum-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact372 : ∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic196 _ _ Shared00.fact237 Shared00.fact237 («conditional_rule.sum-countable-chain-condition» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact373 : FirstCountableTopology (sp8) :=
  propLogic196 _ _ Shared00.fact258 Shared00.fact258 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact374 : FrechetUrysohnSpace (sp8) :=
  propLogic196 _ _ fact140 fact140 («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact375 : SequentialSpace (sp8) :=
  propLogic196 _ _ Shared00.fact262 Shared00.fact262 («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact376 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic196 _ _ Shared00.fact240 Shared00.fact240 («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact377 : TopologyByExample.RadialSpace (sp8) :=
  propLogic196 _ _ fact144 fact144 («conditional_rule.sum-radial» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact378 : SeqCompactSpace (sp8) :=
  propLogic196 _ _ Shared00.fact264 Shared00.fact264 («conditional_rule.sum-sequentially-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact379 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic182 _ _ Shared00.fact259 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact380 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic197 _ _ fact148 fact148 («conditional_rule.sum-contains-beta-nat» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact381 : PerfectlyNormalSpace (sp8) :=
  propLogic196 _ _ fact154 fact154 («conditional_rule.sum-perfectly-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact382 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic196 _ _ fact152 fact152 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact383 : CompletelyNormalSpace (sp8) :=
  propLogic196 _ _ fact155 fact155 («conditional_rule.sum-completely-normal» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact384 : TopologyByExample.HereditarilySeparableSpace (sp8) :=
  propLogic196 _ _ fact289 fact289 («conditional_rule.sum-hereditarily-separable» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact385 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic180 _ _ fact122 («conditional_rule.sum-scattered» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic180 _ _ Shared00.fact272 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact387 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic180 _ _ Shared00.fact251 («conditional_rule.sum-extremally-disconnected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact388 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic180 _ _ Shared00.fact257 («conditional_rule.sum-f-space» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact389 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic198 _ _ _ Shared00.fact228 Shared00.fact228 fact301 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact390 : TopologyByExample.DyadicSpace (sp8) :=
  propLogic196 _ _ Shared00.fact245 Shared00.fact245 («conditional_rule.sum-dyadic» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact391 : TopologyByExample.EberleinCompactSpace (sp8) :=
  propLogic196 _ _ Shared00.fact246 Shared00.fact246 («conditional_rule.sum-eberlein-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact392 : TopologyByExample.CorsonCompactSpace (sp8) :=
  propLogic196 _ _ Shared00.fact231 Shared00.fact231 («conditional_rule.sum-corson-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact393 : ¬(PreconnectedSpace (sp8)) :=
  have h926 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h926
  have h927 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h927
  have _h925 : Nonempty (Circle × Circle) := inferInstance
  have h929 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h929
  have h930 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h930
  have _h928 : Nonempty (Circle × Circle) := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact394 : CompactSpace (sp8) :=
  propLogic196 _ _ Shared00.fact228 Shared00.fact228 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact395 : T2Space (sp8) :=
  propLogic196 _ _ Shared00.fact267 Shared00.fact267 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Circle × Circle)))
private theorem fact396 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact397 : ¬(Finite (sp9)) :=
  propLogic53 _ _ fact396 («conditional_rule.sum-finite» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact398 : T1Space (sp9) :=
  propLogic199 _ _ fact33 fact33 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact399 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  propLogic53 _ _ fact317 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact400 : ¬(Countable (sp9)) :=
  propLogic33 _ _ _ fact398 fact399 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp9)))
private theorem fact401 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic199 _ _ fact321 fact321 («conditional_rule.sum-cardinality-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact402 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic199 _ _ fact325 fact325 («conditional_rule.sum-weight-at-most-c» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact403 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic199 _ _ fact31 fact31 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact404 : TopologicalSpace.SeparableSpace (sp9) :=
  propLogic199 _ _ fact328 fact328 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact405 : ∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic199 _ _ fact331 fact331 («conditional_rule.sum-countable-chain-condition» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact406 : FirstCountableTopology (sp9) :=
  propLogic199 _ _ fact320 fact320 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact407 : FrechetUrysohnSpace (sp9) :=
  propLogic199 _ _ fact334 fact334 («conditional_rule.sum-frechet-urysohn» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact408 : SequentialSpace (sp9) :=
  propLogic199 _ _ fact336 fact336 («conditional_rule.sum-sequential» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact409 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic199 _ _ fact339 fact339 («conditional_rule.sum-countable-tightness» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact410 : TopologyByExample.RadialSpace (sp9) :=
  propLogic199 _ _ fact12 fact12 («conditional_rule.sum-radial» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact411 : SeqCompactSpace (sp9) :=
  propLogic199 _ _ fact16 fact16 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact412 : TopologyByExample.HasNontrivialConvergentSequence unitInterval :=
  propLogic48 _ _ _ fact330 fact396 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (unitInterval)) (h2 := h2))
private theorem fact413 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic50 _ _ fact412 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact414 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic200 _ _ fact20 fact20 («conditional_rule.sum-contains-beta-nat» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact415 : PerfectlyNormalSpace (sp9) :=
  propLogic199 _ _ fact345 fact345 («conditional_rule.sum-perfectly-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact416 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic199 _ _ fact347 fact347 («conditional_rule.sum-hereditarily-paracompact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact417 : CompletelyNormalSpace (sp9) :=
  propLogic199 _ _ fact19 fact19 («conditional_rule.sum-completely-normal» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact418 : TopologyByExample.HereditarilySeparableSpace (sp9) :=
  propLogic199 _ _ fact338 fact338 («conditional_rule.sum-hereditarily-separable» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact419 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic53 _ _ fact29 («conditional_rule.sum-scattered» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact420 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic53 _ _ fact38 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact421 : ¬(ExtremallyDisconnected unitInterval) :=
  propLogic33 _ _ _ fact32 fact37 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (unitInterval)))
private theorem fact422 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic53 _ _ fact421 («conditional_rule.sum-extremally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact423 : RegularSpace unitInterval :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact424 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact425 : CompletelyRegularSpace unitInterval :=
  propLogic18 _ _ _ fact423 fact424 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
private theorem fact426 : ¬(TopologyByExample.FSpace unitInterval) :=
  propLogic26 _ _ _ _ fact425 fact32 fact412 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (unitInterval)))
private theorem fact427 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic53 _ _ fact426 («conditional_rule.sum-f-space» (X := (unitInterval)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact428 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h999 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h998 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic201 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) fact14 fact14 fact11 fact11 h999
    exact h998
private theorem fact429 : TopologyByExample.DyadicSpace (sp9) :=
  propLogic199 _ _ fact330 fact330 («conditional_rule.sum-dyadic» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact430 : TopologyByExample.EberleinCompactSpace unitInterval :=
  propLogic14 _ _ _ fact14 fact31 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (unitInterval)))
private theorem fact431 : TopologyByExample.EberleinCompactSpace (sp9) :=
  propLogic199 _ _ fact430 fact430 («conditional_rule.sum-eberlein-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact432 : TopologyByExample.CorsonCompactSpace unitInterval :=
  propLogic6 _ _ fact430 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (unitInterval)))
private theorem fact433 : TopologyByExample.CorsonCompactSpace (sp9) :=
  propLogic199 _ _ fact432 fact432 («conditional_rule.sum-corson-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact434 : ¬(PreconnectedSpace (sp9)) :=
  have _h1011 : Nonempty unitInterval := inferInstance
  have _h1012 : Nonempty unitInterval := inferInstance
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact435 : CompactSpace (sp9) :=
  propLogic199 _ _ fact14 fact14 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact436 : T2Space (sp9) :=
  propLogic199 _ _ fact32 fact32 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (unitInterval)))
private theorem fact437 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
private theorem fact438 : ¬(Subsingleton unitInterval) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (unitInterval)))
private theorem fact439 : ¬(Countable unitInterval) :=
  propLogic12 _ _ _ fact437 fact438 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)))
private theorem fact440 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem fact441 : PreconnectedSpace unitInterval :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
-- 0000000000011100010000010000: sum(closed-ordinal-c-plus, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)))) := ⟨fact0, fact2, fact3, fact4, fact5, fact1, fact6, fact7, fact8, fact9, fact10, fact13, fact17, fact18, fact21, fact22, fact23, fact24, fact25, fact30, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)) = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  Core.mk_realises 8534016 (dec_false fact0) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact1) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact13) (dec_true fact17) (dec_true fact18) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_false fact30) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (unitInterval)), inferInstance, ⟨fact47, fact48⟩, realises20⟩
-- 0000000011111100000000000011: uniform-cone(sum(fort-two-to-c, todorcevic-corson-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(Finite (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Countable (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SequentialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), @OrderTopology (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact51, fact54, fact56, fact58, fact60, fact53, fact62, fact64, fact67, fact69, fact73, fact74, fact76, fact77, fact79, fact81, fact84, fact83, fact86, fact87, fact88, fact90, fact89, fact92, fact94, fact96, fact66, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow (TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  Core.mk_realises 201342720 (dec_false fact51) (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_false fact60) (dec_false fact53) (dec_false fact62) (dec_false fact64) (dec_true fact67) (dec_true fact69) (dec_true fact73) (dec_true fact74) (dec_true fact76) (dec_true fact77) (dec_false fact79) (dec_false fact81) (dec_false fact84) (dec_false fact83) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact90) (dec_false fact89) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_true fact66) (dec_true fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342720 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), inferInstance, ⟨fact99, fact82⟩, realises33⟩
-- 0000000011111100000000000110: product(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact110, fact111, fact112, fact113, fact114, fact115, fact117, fact118, fact120, fact119, fact121, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact109, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)) = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  Core.mk_realises 100679424 (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact110) (dec_true fact111) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_false fact117) (dec_false fact118) (dec_false fact120) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_true fact109) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (Circle × Circle)), inferInstance, ⟨fact131, fact116⟩, realises34⟩
-- 0000000011111100110000000110: sum(fort-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact132, fact134, fact135, fact136, fact137, fact133, fact138, fact139, fact141, fact142, fact143, fact145, fact146, fact147, fact149, fact150, fact153, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  Core.mk_realises 100876032 (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact133) (dec_false fact138) (dec_false fact139) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_false fact149) (dec_false fact150) (dec_true fact153) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100876032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact167, fact168⟩, realises44⟩
-- 0000000011111100110010000010: sum(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact91, fact169, fact55, fact57, fact59, fact52, fact61, fact63, fact170, fact68, fact72, fact171, fact75, fact172, fact78, fact80, fact173, fact174, fact85, fact175, fact176, fact177, fact178, fact179, fact93, fact95, fact65, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  Core.mk_realises 68370176 (dec_false fact91) (dec_false fact169) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact52) (dec_false fact61) (dec_false fact63) (dec_true fact170) (dec_true fact68) (dec_true fact72) (dec_true fact171) (dec_true fact75) (dec_true fact172) (dec_false fact78) (dec_false fact80) (dec_true fact173) (dec_true fact174) (dec_false fact85) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact93) (dec_false fact95) (dec_true fact65) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact70, fact71⟩, realises47⟩
-- 0000001000000110000000001001: tychonoff-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (¬(Finite TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.TychonoffCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TychonoffCubeTwoToC.Space, @OrderTopology TopologyByExample.TychonoffCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.TychonoffCubeTwoToC.Space)) ∧ (PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space) := ⟨fact183, fact187, fact185, fact181, fact190, fact196, fact197, fact198, fact199, fact201, fact200, fact202, fact203, fact204, fact184, fact189, fact205, fact188, fact206, fact207, fact210, fact213, fact216, fact217, fact191, fact218, fact219, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (TopologyByExample.TychonoffCubeTwoToC.Space) = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  Core.mk_realises 151019584 (dec_false fact183) (dec_false fact187) (dec_false fact185) (dec_false fact181) (dec_false fact190) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact201) (dec_false fact200) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact184) (dec_false fact189) (dec_false fact205) (dec_false fact188) (dec_false fact206) (dec_false fact207) (dec_false fact210) (dec_false fact213) (dec_false fact216) (dec_false fact217) (dec_true fact191) (dec_false fact218) (dec_false fact219) (dec_true fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019584 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TychonoffCubeTwoToC.Space), inferInstance, ⟨fact193, fact192⟩, realises55⟩
-- 0011000011111100000000000010: product(todorcevic-corson-compact, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(Finite ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), @OrderTopology ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)))) := ⟨fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact237, fact238, fact240, fact239, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact229, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)) = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  Core.mk_realises 67125004 (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_false fact237) (dec_false fact238) (dec_false fact240) (dec_false fact239) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact229) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (67125004 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TodorcevicCorsonCompact.Space) × (Circle × Circle)), inferInstance, ⟨fact250, fact236⟩, realises114⟩
-- 0011011111111101111000000000: sum(sum(double-arrow, torus), torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(Finite (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(Countable (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SequentialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), @OrderTopology (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)))) := ⟨fact252, fact256, fact258, fact260, fact262, fact264, fact266, fact268, fact270, fact272, fact274, fact276, fact278, fact280, fact282, fact284, fact286, fact288, fact291, fact293, fact295, fact297, fact299, fact303, fact305, fact307, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)) = (fun i ↦ (507884 : Nat).testBit i.val) :=
  Core.mk_realises 507884 (dec_false fact252) (dec_false fact256) (dec_true fact258) (dec_true fact260) (dec_false fact262) (dec_true fact264) (dec_true fact266) (dec_true fact268) (dec_true fact270) (dec_true fact272) (dec_true fact274) (dec_true fact276) (dec_true fact278) (dec_true fact280) (dec_false fact282) (dec_true fact284) (dec_true fact286) (dec_true fact288) (dec_true fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact303) (dec_false fact305) (dec_false fact307) (dec_false fact309) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (507884 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.DoubleArrow) ⊕ (Circle × Circle)) ⊕ (Circle × Circle)), inferInstance, ⟨fact311, fact313⟩, realises166⟩
-- 0011011111111101111000010000: sum(double-arrow, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (∃ o : LinearOrder ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), @OrderTopology ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)))) := ⟨fact314, fact319, fact322, fact326, fact327, fact329, fact332, fact333, fact335, fact337, fact340, fact341, fact342, fact343, fact344, fact346, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (unitInterval)) = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  Core.mk_realises 8896492 (dec_false fact314) (dec_false fact319) (dec_true fact322) (dec_true fact326) (dec_false fact327) (dec_true fact329) (dec_true fact332) (dec_true fact333) (dec_true fact335) (dec_true fact337) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_true fact346) (dec_true fact348) (dec_true fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8896492 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (unitInterval)), inferInstance, ⟨fact361, fact362⟩, realises168⟩
-- 0011111111111101111000001110: sum(torus, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(Finite ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (Cardinal.mk ((Circle × Circle) ⊕ (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.MetrizableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologicalSpace.SeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (∀ S : Set (Set ((Circle × Circle) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (FrechetUrysohnSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SequentialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (SeqCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (PerfectlyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (CompletelyNormalSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.HereditarilySeparableSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((Circle × Circle) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((Circle × Circle) ⊕ (Circle × Circle)), @OrderTopology ((Circle × Circle) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.EberleinCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((Circle × Circle) ⊕ (Circle × Circle))) ∧ (¬(PreconnectedSpace ((Circle × Circle) ⊕ (Circle × Circle)))) := ⟨fact365, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((Circle × Circle) ⊕ (Circle × Circle)) = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  Core.mk_realises 117948412 (dec_false fact365) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372) (dec_true fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_false fact380) (dec_true fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_true fact391) (dec_true fact392) (dec_false fact393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (117948412 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Circle × Circle)), inferInstance, ⟨fact394, fact395⟩, realises171⟩
-- 0011111111111101111000011110: two-closed-intervals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(Finite (unitInterval ⊕ unitInterval))) ∧ (¬(Countable (unitInterval ⊕ unitInterval))) ∧ (Cardinal.mk (unitInterval ⊕ unitInterval) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (unitInterval ⊕ unitInterval)) ∧ (TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval)) ∧ (∀ S : Set (Set (unitInterval ⊕ unitInterval)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (unitInterval ⊕ unitInterval)) ∧ (FrechetUrysohnSpace (unitInterval ⊕ unitInterval)) ∧ (SequentialSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CountablyTightSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.RadialSpace (unitInterval ⊕ unitInterval)) ∧ (SeqCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ContainsBetaNat (unitInterval ⊕ unitInterval))) ∧ (PerfectlyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilyParacompactSpace (unitInterval ⊕ unitInterval)) ∧ (CompletelyNormalSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.HereditarilySeparableSpace (unitInterval ⊕ unitInterval)) ∧ (¬(TopologyByExample.ScatteredSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval))) ∧ (¬(ExtremallyDisconnected (unitInterval ⊕ unitInterval))) ∧ (¬(TopologyByExample.FSpace (unitInterval ⊕ unitInterval))) ∧ (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.EberleinCompactSpace (unitInterval ⊕ unitInterval)) ∧ (TopologyByExample.CorsonCompactSpace (unitInterval ⊕ unitInterval)) ∧ (¬(PreconnectedSpace (unitInterval ⊕ unitInterval))) := ⟨fact397, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact422, fact427, fact428, fact429, fact431, fact433, fact434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow (unitInterval ⊕ unitInterval) = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  Core.mk_realises 126337020 (dec_false fact397) (dec_false fact400) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_true fact413) (dec_false fact414) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact422) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_true fact431) (dec_true fact433) (dec_false fact434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (126337020 : Nat).testBit i.val) :=
  ⟨(unitInterval ⊕ unitInterval), inferInstance, ⟨fact435, fact436⟩, realises173⟩
-- 0011111111111101111000011111: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(Finite unitInterval)) ∧ (¬(Countable unitInterval)) ∧ (Cardinal.mk unitInterval ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (TopologicalSpace.SeparableSpace unitInterval) ∧ (∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology unitInterval) ∧ (FrechetUrysohnSpace unitInterval) ∧ (SequentialSpace unitInterval) ∧ (TopologyByExample.CountablyTightSpace unitInterval) ∧ (TopologyByExample.RadialSpace unitInterval) ∧ (SeqCompactSpace unitInterval) ∧ (TopologyByExample.HasNontrivialConvergentSequence unitInterval) ∧ (¬(TopologyByExample.ContainsBetaNat unitInterval)) ∧ (PerfectlyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilyParacompactSpace unitInterval) ∧ (CompletelyNormalSpace unitInterval) ∧ (TopologyByExample.HereditarilySeparableSpace unitInterval) ∧ (¬(TopologyByExample.ScatteredSpace unitInterval)) ∧ (¬(ZeroDimensionalSpace unitInterval)) ∧ (¬(ExtremallyDisconnected unitInterval)) ∧ (¬(TopologyByExample.FSpace unitInterval)) ∧ (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace unitInterval) ∧ (TopologyByExample.EberleinCompactSpace unitInterval) ∧ (TopologyByExample.CorsonCompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) := ⟨fact396, fact439, fact321, fact325, fact31, fact328, fact331, fact320, fact334, fact336, fact339, fact12, fact16, fact412, fact20, fact345, fact347, fact19, fact338, fact29, fact38, fact421, fact426, fact11, fact330, fact430, fact432, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (unitInterval) = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  Core.mk_realises 260554748 (dec_false fact396) (dec_false fact439) (dec_true fact321) (dec_true fact325) (dec_true fact31) (dec_true fact328) (dec_true fact331) (dec_true fact320) (dec_true fact334) (dec_true fact336) (dec_true fact339) (dec_true fact12) (dec_true fact16) (dec_true fact412) (dec_false fact20) (dec_true fact345) (dec_true fact347) (dec_true fact19) (dec_true fact338) (dec_false fact29) (dec_false fact38) (dec_false fact421) (dec_false fact426) (dec_true fact11) (dec_true fact330) (dec_true fact430) (dec_true fact432) (dec_true fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (260554748 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, ⟨fact14, fact32⟩, realises174⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
