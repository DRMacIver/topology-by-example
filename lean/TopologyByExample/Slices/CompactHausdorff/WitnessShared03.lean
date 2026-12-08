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
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.ThomasPlank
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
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
Generated shared base-space witness facts (shard 03).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
theorem fact1 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
theorem fact2 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
theorem fact3 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
theorem fact4 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ fact3 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact5 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact6 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic37 _ _ _ _ _ fact0 fact1 fact2 fact5 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4))
theorem fact7 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic29 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact8 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact9 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic30 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact10 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact11 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
theorem fact12 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
theorem fact13 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 _ _ _ fact12 fact7 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact14 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic38 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact15 : CountablyCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic17 _ _ _ fact1 fact4 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact17 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact18 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ fact13 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact19 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ fact3 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact20 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 _ _ _ fact11 fact19 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact21 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic15 _ _ _ _ fact1 fact2 fact7 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact22 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact23 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic56 _ _ _ _ fact0 fact10 fact2 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact24 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic13 _ _ _ fact22 fact23 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem fact25 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic31 _ _ _ fact24 fact17 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact26 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ fact3 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact27 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic24 _ _ _ fact2 fact8 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact28 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ fact3 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact29 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact30 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic11 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact31 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact32 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact33 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h56 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h55 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic11 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) fact8 h56
  exact h55
theorem fact34 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact35 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic19 _ _ _ fact32 fact26 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact36 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic43 _ _ _ fact6 fact2 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact37 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic39 _ _ _ _ fact1 fact2 fact36 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact38 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic17 _ _ _ fact11 fact30 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact39 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic48 _ _ _ _ fact34 fact2 fact38 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact40 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 _ _ _ fact15 fact36 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact41 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact42 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact43 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h73 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h72 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact42 h73
    exact h72
theorem fact44 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact45 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ _ fact41 fact43 fact44 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact46 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h76 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h75 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact42 h76
    exact h75
theorem fact47 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact48 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact49 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ fact48 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact50 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h82 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h79 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic20 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact42 fact49 h82
  exact h79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact51 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h85 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h84 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic44 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact41 fact42 fact48 h85
  exact h84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact52 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h86 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h83 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic52 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact42 fact51 h86
  exact h83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact53 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h88 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h87 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic52 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact42 fact51 h88
  exact h87
theorem fact54 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact55 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic21 _ _ _ fact46 fact49 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact56 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ fact50 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact57 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact58 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact59 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic22 _ _ _ _ _ fact41 fact43 fact58 fact47 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
theorem fact60 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact61 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ fact53 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact62 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact63 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact64 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic9 _ _ _ _ fact41 fact43 fact63 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic13 _ _ _ fact64 fact58 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
theorem fact66 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ fact53 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact67 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic17 _ _ _ fact54 fact51 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact68 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h116 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h115 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact42 h116
    exact h115
theorem fact69 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact70 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
theorem fact71 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact72 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact73 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact74 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
theorem fact75 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ _ fact72 fact73 fact74 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3))
theorem fact76 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
theorem fact77 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic3 _ _ _ fact76 fact73 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact78 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
theorem fact79 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic7 _ _ fact77 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact80 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact81 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact82 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ _ _ fact73 fact81 fact75 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact83 : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact84 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic57 _ _ _ _ _ fact72 fact73 fact80 fact75 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact85 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact86 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact87 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact88 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact89 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact90 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact72 fact89 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact91 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ fact84 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact92 : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ fact89 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact93 : ¬(PreirreducibleSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 _ _ _ fact73 fact92 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact94 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact78 fact93 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact95 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic22 _ _ _ _ _ fact72 fact73 fact89 fact79 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact96 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic15 _ _ _ _ fact72 fact73 fact75 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact97 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact98 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h168 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact99 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic19 _ _ _ fact85 fact90 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact100 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic23 _ _ _ fact97 fact99 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem fact101 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact102 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact103 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h179 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h178 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic16 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) fact86 fact96 h179
  exact h178
theorem fact104 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact105 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact106 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic17 _ _ _ fact87 fact96 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact107 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic17 _ _ _ fact78 fact102 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact108 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic48 _ _ _ _ fact105 fact73 fact107 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact109 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic26 _ _ _ fact85 fact87 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact110 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic17 _ _ _ fact78 fact90 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact111 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ fact110 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact112 : Finite Bool :=
  have h198 : Finite Bool := inferInstance
  let : Finite Bool := h198
  (by
    let X := Bool
    let h_finite := h198
    exact (inferInstance))
theorem fact113 : CompactSpace Bool :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact114 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact115 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact116 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact117 : ¬(Subsingleton Bool) :=
  have h207 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h207
  (by
    let X := Bool
    let h_nontrivial := h207
    exact (not_subsingleton X))
theorem fact118 : ¬(PreconnectedSpace Bool) :=
  propLogic58 _ _ _ fact114 fact117 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact119 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact120 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic30 _ _ _ fact113 fact119 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact121 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact122 : Countable Bool :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact123 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact124 : TopologyByExample.DyadicSpace Bool :=
  propLogic30 _ _ _ fact113 fact119 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)))
theorem fact125 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact126 : ExtremallyDisconnected Bool :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact127 : TopologyByExample.FSpace Bool :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Bool)))
theorem fact128 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact129 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact130 : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic38 _ _ fact112 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)))
theorem fact131 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact132 : SeqCompactSpace Bool :=
  propLogic18 _ _ _ fact113 fact122 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact133 : T2Space Bool :=
  propLogic1 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact134 : T1Space Bool :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact135 : TotallyDisconnectedSpace Bool :=
  propLogic4 _ _ _ _ fact113 fact125 fact123 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact136 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact137 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h244 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h244
  have h245 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h244
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h245
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h244
    let h_infinite := h245
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact138 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact139 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact138 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact140 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact141 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact142 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact143 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact144 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact145 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact146 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic50 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact147 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact148 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact149 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h263 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h263
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h263
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact150 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact151 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic58 _ _ _ fact147 fact150 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact152 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem fact153 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic59 _ _ _ _ fact140 fact144 fact152 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact154 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact155 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact156 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact157 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic38 _ _ fact137 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact158 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact141 fact150 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact159 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h281 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h281
  have h282 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h281
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h282
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h281
    let h_infinite := h282
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact145 fact159 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact161 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact144 fact160 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact162 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact145 fact159 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact163 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ _ fact143 fact144 fact162 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact164 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ _ fact148 fact150 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact165 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h294 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * - 
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h293 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic60 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact140 fact152 fact149 h294
  exact h293
theorem fact167 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ _ fact156 fact149 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact168 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact169 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact170 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact171 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact169 fact170 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact172 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic27 _ _ _ _ fact140 fact144 fact139 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact173 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact174 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
theorem fact175 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact176 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h308 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h307 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact175 h308
    exact h307
theorem fact177 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
theorem fact178 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact179 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
theorem fact180 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic7 _ _ fact176 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact181 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
theorem fact182 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic24 _ _ _ fact181 fact173 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact183 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
theorem fact184 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
theorem fact185 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic44 _ _ _ _ fact174 fact183 fact184 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact186 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic15 _ _ _ _ fact174 fact183 fact173 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact187 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h320 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h317 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic52 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact175 fact186 h320
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact188 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h322 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h321 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic52 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact175 fact186 h322
  exact h321
theorem fact189 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact190 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic11 _ _ fact187 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact191 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic11 _ _ fact182 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact192 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact193 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact194 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic6 _ _ _ fact183 fact193 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact195 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 _ _ _ _ fact178 fact183 fact192 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact196 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic53 _ _ fact192 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact197 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic54 _ _ _ _ fact183 fact181 fact173 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact198 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact199 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h342 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h341 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic49 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact174 fact175 fact186 h342
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact200 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h346 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h345 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact175 h346
    exact h345
theorem fact201 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ _ _ fact183 fact200 fact173 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact202 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact201 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact203 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic11 _ _ fact186 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact204 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic17 _ _ _ fact189 fact186 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact205 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h354 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h353 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic26 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) fact175 fact189 h354
    exact h353
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
