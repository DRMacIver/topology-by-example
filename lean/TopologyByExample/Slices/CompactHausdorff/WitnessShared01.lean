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
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact1 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) :=
  propLogic3 _ _ fact0 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1))
theorem fact2 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
theorem fact3 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h4 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h3 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact3 h4
    exact h3
theorem fact5 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
theorem fact6 : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic50 _ _ _ fact2 fact5 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact7 : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact8 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
theorem fact9 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 _ _ fact4 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact10 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
theorem fact11 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 _ _ _ fact10 fact0 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact12 : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact13 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic17 _ _ _ _ fact2 fact5 fact0 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact14 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h18 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h15 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic24 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact3 fact13 h18
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact15 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h20 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h19 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic24 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact3 fact13 h20
  exact h19
theorem fact16 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact17 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact18 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact19 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact20 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic21 _ _ fact19 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact21 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic36 _ _ _ fact5 fact20 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact22 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic39 _ _ _ _ fact7 fact5 fact19 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact23 : ¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic62 _ _ fact19 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact24 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic63 _ _ _ _ fact5 fact10 fact0 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact25 : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic4 _ _ fact24 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact26 : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition27 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  have h42 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  exact h42
theorem fact28 : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  have _h43 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition27
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact29 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h46 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h45 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic64 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact2 fact3 fact13 h46
  exact h45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact30 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h50 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h49 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact3 h50
    exact h49
theorem fact31 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic37 _ _ _ _ fact5 fact30 fact0 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact32 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact33 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h54 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h53 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic45 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact3 fact8 h54
    exact h53
theorem fact34 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact35 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic11 _ _ _ fact16 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact36 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 _ _ _ fact10 fact0 (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact37 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h62 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h61 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic45 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact3 fact16 h62
    exact h61
theorem fact38 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic11 _ _ _ fact33 fact35 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact39 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact40 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic0 _ _ fact39 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact41 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact42 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h68 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h67 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact41 h68
    exact h67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact43 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h71 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h70 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic1 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact41 h71
    exact h70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact44 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h72 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h69 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic0 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact43 h72
    exact h69
theorem fact45 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic21 _ _ fact40 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact46 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact47 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact48 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic36 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact49 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic36 _ _ _ fact46 fact48 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact50 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
theorem fact51 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact52 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h83 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h82 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic34 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) fact43 fact46 h83
    exact h82
theorem fact53 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
theorem fact54 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact55 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact56 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact57 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic22 _ _ _ fact56 fact48 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact58 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic5 _ _ _ fact51 fact48 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact59 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact60 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact61 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact62 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic6 _ _ _ _ _ fact42 fact60 fact61 fact45 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4))
theorem fact63 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem fact64 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact65 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact66 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact67 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic42 _ _ _ fact66 fact55 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact68 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic43 _ _ _ fact65 fact67 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact69 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact70 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h112 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h111 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic25 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact42 fact43 fact56 h112
    exact h111
theorem fact71 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact72 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact73 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic8 _ _ _ fact72 fact55 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact74 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic50 _ _ _ fact42 fact60 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact75 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic65 _ _ _ _ _ fact70 fact51 fact74 fact65 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact76 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)))
theorem fact77 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact78 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic34 _ _ _ fact60 fact77 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact79 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic42 _ _ _ fact69 fact50 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact80 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h132 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h131 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic45 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact43 fact54 h132
    exact h131
theorem fact81 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic10 _ _ _ _ fact42 fact60 fact40 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3))
theorem fact82 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic66 _ _ _ _ fact60 fact72 fact77 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact83 : Finite Bool :=
  have h139 : Finite Bool := inferInstance
  let : Finite Bool := h139
  (by
    let X := Bool
    let h_finite := h139
    exact (inferInstance))
theorem fact84 : CompactSpace Bool :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact85 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact86 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact87 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact88 : ¬(Subsingleton Bool) :=
  have h148 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h148
  (by
    let X := Bool
    let h_nontrivial := h148
    exact (not_subsingleton X))
theorem fact89 : ¬(PreconnectedSpace Bool) :=
  propLogic51 _ _ _ fact85 fact88 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact90 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact91 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic50 _ _ _ fact84 fact90 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact92 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact93 : Countable Bool :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact94 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact95 : TopologyByExample.DyadicSpace Bool :=
  propLogic50 _ _ _ fact84 fact90 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)))
theorem fact96 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact97 : TopologyByExample.FSpace Bool :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (Bool)))
theorem fact98 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact99 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact100 : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic15 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)))
theorem fact101 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact102 : SeqCompactSpace Bool :=
  propLogic41 _ _ _ fact84 fact93 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact103 : T2Space Bool :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact104 : T1Space Bool :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact105 : TotallyDisconnectedSpace Bool :=
  propLogic35 _ _ _ _ fact84 fact96 fact94 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact106 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact107 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h183 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h183
  have h184 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h183
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h184
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h183
    let h_infinite := h184
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact108 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact109 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact108 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact110 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic15 _ _ fact108 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact111 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact112 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact113 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact114 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact115 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact116 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact117 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact118 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact119 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact120 : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact121 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h206 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h206
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h206
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact122 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact123 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic51 _ _ _ fact118 fact122 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact124 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem fact125 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic52 _ _ _ _ fact111 fact115 fact124 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact126 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact127 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact128 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact129 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic15 _ _ fact107 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact130 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact112 fact122 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact131 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h224 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h224
  have h225 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h224
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h225
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h224
    let h_infinite := h225
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact132 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact116 fact131 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact133 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic36 _ _ _ fact115 fact132 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact134 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact116 fact131 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact135 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ _ fact114 fact115 fact134 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact136 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact119 fact122 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact137 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact138 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h237 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h236 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic55 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact111 fact124 fact121 h237
  exact h236
theorem fact139 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact128 fact121 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact140 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact141 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact142 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact143 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ _ fact141 fact142 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact144 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ _ fact111 fact115 fact109 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact145 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
theorem fact146 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact147 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact148 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h254 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h253 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact147 h254
    exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact149 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h256 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h255 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact147 h256
    exact h255
theorem fact150 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact151 : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic67 _ _ _ _ fact148 fact149 fact150 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact152 : CompletelyRegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic68 _ _ _ _ fact149 fact150 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
theorem fact153 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact145 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact154 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
theorem fact155 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact156 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact157 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact158 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact159 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact160 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact159 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact161 : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic28 _ _ fact157 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact162 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
theorem fact163 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact164 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact165 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact164 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact166 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact167 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact165 fact166 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact168 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic31 _ _ _ fact163 fact167 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact169 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h283 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h274 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic24 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact162 fact168 h283
  exact h274
theorem fact170 : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact171 : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact172 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h292 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h291 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic45 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact147 fact165 h292
    exact h291
theorem fact173 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact174 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact172 fact173 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact175 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic36 _ _ _ fact149 fact174 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact176 : ¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact175 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact177 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic32 _ _ _ fact149 fact150 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact178 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact172 fact173 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact179 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
theorem fact180 : ¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic39 _ _ _ _ fact152 fact177 fact179 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact181 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact173 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact182 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact165 fact166 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact183 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact182 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact184 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact185 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact184 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact186 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact187 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact186 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact189 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h321 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h320 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic1 (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) fact162 h321
    exact h320
theorem fact190 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact191 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic26 _ _ fact190 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
theorem fact192 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ fact158 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact193 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact194 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic69 _ _ fact193 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact195 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ _ fact146 fact177 fact145 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)) (h3 := h3))
theorem fact196 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic41 _ _ _ fact190 fact163 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact197 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic66 _ _ _ _ fact149 fact196 fact150 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact198 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic70 _ _ _ fact197 fact150 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact199 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
theorem fact200 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
theorem fact201 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
theorem fact202 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact203 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
theorem fact204 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic50 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact205 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic12 _ _ fact204 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact206 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact207 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic41 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact208 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact209 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic1 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact210 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
theorem fact211 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic66 _ _ _ _ fact203 fact208 fact209 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact212 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem fact213 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem fact214 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact215 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact216 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact217 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic34 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact218 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem fact219 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem fact220 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact221 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact222 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic36 _ _ _ fact218 fact221 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact223 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic21 _ _ fact212 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact224 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem fact225 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact226 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact227 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact228 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact229 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact230 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact231 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem fact232 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact231 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact233 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact234 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem fact235 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic30 _ _ _ fact227 fact232 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact236 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic36 _ _ _ fact216 fact235 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact237 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact238 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic6 _ _ _ _ _ fact214 fact216 fact237 fact223 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem fact239 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact240 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic43 _ _ _ fact239 fact235 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem fact241 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact242 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact243 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h399 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h396 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) fact213 fact242 h399
  exact h396
theorem fact244 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic11 _ _ _ fact230 fact219 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact245 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact246 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic45 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact247 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic10 _ _ _ _ fact214 fact216 fact212 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
theorem fact248 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact249 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact250 : T2Space Circle :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact251 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact252 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic71 _ _ _ _ fact248 fact250 fact251 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)))
theorem fact253 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic72 _ _ fact252 fact252 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
theorem fact254 : CompactSpace (Circle × Circle) :=
  propLogic72 _ _ fact248 fact248 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact255 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic50 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem fact256 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem fact257 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic72 _ _ fact256 fact256 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact258 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact259 : TopologicalSpace.SeparableSpace Circle :=
  propLogic45 _ _ _ fact258 fact248 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact260 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic72 _ _ fact259 fact259 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
theorem fact261 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
theorem fact262 : SecondCountableTopology Circle :=
  propLogic50 _ _ _ fact249 fact259 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact263 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)))
theorem fact264 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Circle)))
theorem fact265 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic73 _ _ _ _ fact248 fact250 fact264 fact264 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem fact266 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact267 : ¬(DiscreteTopology Circle) :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition268 : Nonempty Circle := by
  have h441 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h441
theorem fact269 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h442 : Nonempty Circle := condition268
  propLogic74 _ _ fact267 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
theorem fact270 : TopologyByExample.DyadicSpace Circle :=
  propLogic50 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
theorem fact271 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic72 _ _ fact270 fact270 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
theorem fact272 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic72 _ _ fact255 fact255 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact273 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact274 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact273 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact275 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact276 : ¬(ExtremallyDisconnected Circle) :=
  propLogic22 _ _ _ fact250 fact275 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Circle)))
theorem fact277 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h457 : Nonempty Circle := condition268
  propLogic74 _ _ fact276 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
theorem fact278 : RegularSpace Circle :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact279 : WeaklyLocallyCompactSpace Circle :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact280 : CompletelyRegularSpace Circle :=
  propLogic34 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Circle)))
theorem fact281 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact282 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic75 _ _ _ fact270 fact281 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
theorem fact283 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic39 _ _ _ _ fact280 fact250 fact282 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)))
theorem fact284 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h470 : Nonempty Circle := condition268
  have _h471 : Nonempty Circle := condition268
  propLogic76 _ _ fact283 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
theorem fact285 : FirstCountableTopology (Circle × Circle) :=
  propLogic72 _ _ fact251 fact251 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact286 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h476 : Nonempty Circle := condition268
  have _h477 : Nonempty Circle := condition268
  propLogic77 _ _ fact282 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
theorem fact287 : FrechetUrysohnSpace Circle :=
  propLogic1 _ _ fact251 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact288 : SequentialSpace Circle :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact289 : SequentialSpace (Circle × Circle) :=
  propLogic78 _ _ _ _ _ fact248 fact250 fact251 fact288 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact290 : CountablyCompactSpace Circle :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact291 : SeqCompactSpace Circle :=
  propLogic45 _ _ _ fact288 fact290 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact292 : SeqCompactSpace (Circle × Circle) :=
  propLogic72 _ _ fact291 fact291 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)))
theorem fact293 : T1Space Circle :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact294 : T1Space (Circle × Circle) :=
  propLogic72 _ _ fact293 fact293 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact295 : T2Space (Circle × Circle) :=
  propLogic72 _ _ fact250 fact250 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact296 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic45 _ _ _ fact259 fact278 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Circle)))
theorem fact297 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic72 _ _ fact296 fact296 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
theorem fact298 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic79 _ _ _ _ _ fact248 fact250 fact249 fact266 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact299 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h504 : Nonempty Circle := condition268
  have _h505 : Nonempty Circle := condition268
  propLogic80 _ _ fact298 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
theorem fact300 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic47 _ _ fact71 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact301 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic47 _ _ fact54 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact302 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic46 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact303 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic47 _ _ fact75 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact304 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact305 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact306 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact307 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic61 _ _ fact45 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
theorem fact308 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic61 _ _ fact49 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact309 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic47 _ _ fact56 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact310 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic74 _ _ fact47 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact311 : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic22 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact312 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic61 _ _ fact58 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact313 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact314 : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact315 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic6 _ _ _ _ _ fact302 fact313 fact314 fact307 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h4 := h4))
theorem fact316 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact317 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic47 _ _ fact80 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact318 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic7 _ _ _ fact317 fact314 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h2 := h2))
theorem fact319 : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact320 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic74 _ _ fact73 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact321 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic74 _ _ fact48 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact322 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact323 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic44 _ _ _ _ _ fact302 fact313 fact309 fact311 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact324 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic11 _ _ _ fact306 fact319 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
