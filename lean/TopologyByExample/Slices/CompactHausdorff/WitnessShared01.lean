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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
theorem fact0 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact1 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h3 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h2 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact1 h3
    exact h2
theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact4 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic21 _ _ _ _ fact0 fact2 fact3 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact5 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h6 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h5 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact1 h6
    exact h5
theorem fact6 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic24 _ _ fact5 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact7 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact8 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact9 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h12 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h9 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic29 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact1 fact8 h12
  exact h9
theorem fact10 : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact11 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h17 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h16 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic33 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact0 fact1 fact7 h17
  exact h16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact12 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h18 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h15 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic35 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact1 fact11 h18
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact13 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h20 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h19 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic35 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact1 fact11 h20
  exact h19
theorem fact14 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact15 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact16 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact17 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact18 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic19 _ _ _ fact0 fact17 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact19 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact20 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic25 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact21 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic23 _ _ _ fact2 fact20 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact22 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 _ _ _ _ _ fact0 fact2 fact19 fact6 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
theorem fact23 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact24 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic7 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
theorem fact26 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact27 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ _ fact14 fact11 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact28 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h48 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h47 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact1 h48
    exact h47
theorem fact29 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact30 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact31 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) :=
  propLogic3 _ _ fact30 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1))
theorem fact32 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
theorem fact33 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact34 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h54 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h53 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact33 h54
    exact h53
theorem fact35 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
theorem fact36 : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic18 _ _ _ fact32 fact35 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact37 : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact38 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
theorem fact39 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic24 _ _ fact34 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact40 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
theorem fact41 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 _ _ _ fact40 fact30 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact42 : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact43 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic34 _ _ _ _ fact32 fact35 fact30 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact44 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h68 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h65 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic35 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact33 fact43 h68
  exact h65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact45 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h70 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h69 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic35 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact33 fact43 h70
  exact h69
theorem fact46 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact47 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact48 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact49 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact50 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic24 _ _ fact49 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact51 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic23 _ _ _ fact35 fact50 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact52 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic26 _ _ _ _ fact37 fact35 fact49 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact53 : ¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic36 _ _ fact49 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact54 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic37 _ _ _ _ fact35 fact40 fact30 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact55 : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact56 : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition57 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  have h92 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  exact h92
theorem fact58 : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  have _h93 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition57
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact59 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h96 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h95 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic38 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact32 fact33 fact43 h96
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact60 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h100 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h99 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact33 h100
    exact h99
theorem fact61 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic39 _ _ _ _ fact35 fact60 fact30 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact62 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact63 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h104 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h103 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic32 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact33 fact38 h104
    exact h103
theorem fact64 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact65 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic11 _ _ _ fact46 fact43 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact66 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic8 _ _ _ fact40 fact30 (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact67 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h112 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h111 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic32 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact33 fact46 h112
    exact h111
theorem fact68 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic11 _ _ _ fact63 fact65 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact69 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact70 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic0 _ _ fact69 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact71 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact72 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h118 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h117 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact71 h118
    exact h117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact73 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h121 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h120 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic1 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact71 h121
    exact h120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact74 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h122 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h119 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic0 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact73 h122
    exact h119
theorem fact75 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic24 _ _ fact70 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact76 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact77 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact78 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic23 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact79 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic23 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact80 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
theorem fact81 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact82 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h133 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h132 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic22 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) fact73 fact76 h133
    exact h132
theorem fact83 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
theorem fact84 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact85 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact86 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact87 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic29 _ _ _ fact86 fact78 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact88 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic5 _ _ _ fact81 fact78 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact89 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact90 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact91 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact92 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic6 _ _ _ _ _ fact72 fact90 fact91 fact75 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4))
theorem fact93 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem fact94 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact95 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact96 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact97 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic28 _ _ _ fact96 fact85 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact98 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic30 _ _ _ fact95 fact97 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact99 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact100 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h162 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h161 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic53 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact72 fact73 fact86 h162
    exact h161
theorem fact101 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact102 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact103 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic8 _ _ _ fact102 fact85 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact104 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic18 _ _ _ fact72 fact90 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact105 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic54 _ _ _ _ _ fact100 fact81 fact104 fact95 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact106 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)))
theorem fact107 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact108 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic22 _ _ _ fact90 fact107 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact109 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic28 _ _ _ fact99 fact80 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact110 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h182 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h181 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic32 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact73 fact84 h182
    exact h181
theorem fact111 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic10 _ _ _ _ fact72 fact90 fact70 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h3 := h3))
theorem fact112 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic40 _ _ _ _ fact90 fact102 fact107 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact113 : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
theorem fact114 : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
theorem fact115 : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
theorem fact116 : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum :=
  propLogic41 _ _ _ _ fact113 fact114 fact115 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact117 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
theorem fact118 : CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic22 _ _ _ fact117 fact114 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact119 : ¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_preconnectedSpace
theorem fact120 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic24 _ _ fact118 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact121 : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
theorem fact122 : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
theorem fact123 : FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact124 : SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact125 : TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact126 : CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact127 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact128 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
theorem fact129 : ¬(HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact130 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact131 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact132 : SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact133 : LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact134 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic11 _ _ _ fact113 fact128 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact135 : ¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic28 _ _ _ fact133 fact129 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact136 : TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact137 : SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic32 _ _ _ fact124 fact126 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact138 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic10 _ _ _ _ fact113 fact114 fact116 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h3 := h3))
theorem fact139 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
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
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact140 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact141 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact140 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact142 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic13 _ _ fact140 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact143 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact144 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact145 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact146 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact147 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact148 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact149 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact150 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact151 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact152 : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact142 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact153 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h247 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h247
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h247
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact154 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact155 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic17 _ _ _ fact150 fact154 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact156 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem fact157 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic57 _ _ _ _ fact143 fact147 fact156 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact158 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact159 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact160 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact161 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ fact139 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact162 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact144 fact154 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact163 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h265 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h265
  have h266 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h265
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h266
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h265
    let h_infinite := h266
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact164 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact148 fact163 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact165 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact147 fact164 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact166 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact148 fact163 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact167 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic26 _ _ _ _ fact146 fact147 fact166 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact168 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact151 fact154 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact169 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact170 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h278 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h277 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic58 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact143 fact156 fact153 h278
  exact h277
theorem fact171 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact160 fact153 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact172 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact173 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact174 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact175 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact173 fact174 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact176 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ _ fact143 fact147 fact141 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact177 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem fact178 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact179 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact180 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact181 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact182 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact183 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact184 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact185 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic25 _ _ _ fact184 fact178 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact186 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic25 _ _ _ fact184 fact178 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact187 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact188 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact189 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact190 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact191 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact192 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact193 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact194 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact195 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h304 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h303 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact194 h304
    exact h303
theorem fact196 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact197 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact198 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact199 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact200 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact199 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact201 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h313 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h312 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact194 h313
    exact h312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact202 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h316 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h315 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic32 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact194 fact200 h316
    exact h315
theorem fact203 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact204 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic25 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact205 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic23 _ _ _ fact201 fact204 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact206 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact207 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact202 fact203 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact208 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact209 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic25 _ _ _ fact200 fact193 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact210 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic25 _ _ _ fact200 fact193 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact211 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact212 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact213 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact214 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic19 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact215 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact216 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic40 _ _ _ _ fact201 fact214 fact215 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact217 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact218 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact219 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact220 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic59 _ _ _ fact218 fact219 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact221 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic60 _ _ fact220 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact222 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem fact223 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact222 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem fact224 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic24 _ _ fact223 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact225 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic60 _ _ fact224 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
theorem fact226 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact227 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h348 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h347 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact221 h348
  exact h347
theorem fact228 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact229 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact230 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic61 _ _ fact229 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact231 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact232 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact233 : T1Space TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact234 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic61 _ _ fact233 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact235 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact236 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic62 _ _ _ fact232 fact235 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact237 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic19 _ _ _ fact230 fact234 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact238 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic22 _ _ _ fact232 fact235 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact239 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic32 _ _ _ fact218 fact238 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact240 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ _ _ fact235 fact232 fact239 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact241 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact242 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact243 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic40 _ _ _ _ fact232 fact242 fact235 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact244 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic64 _ _ _ fact243 fact235 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact245 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem fact246 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem fact247 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact248 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact249 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact250 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic22 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact251 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem fact252 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem fact253 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact254 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact255 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic23 _ _ _ fact251 fact254 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact256 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic24 _ _ fact245 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact257 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem fact258 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact259 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact260 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact246 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact261 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact262 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact263 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact264 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem fact265 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact266 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact267 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem fact268 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic25 _ _ _ fact260 fact265 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact269 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic23 _ _ _ fact249 fact268 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact270 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact271 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic6 _ _ _ _ _ fact247 fact249 fact270 fact256 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem fact272 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact273 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 _ _ _ fact272 fact268 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem fact274 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact275 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact276 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h420 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h417 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) fact246 fact275 h420
  exact h417
theorem fact277 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic11 _ _ _ fact263 fact252 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact278 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact279 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic32 _ _ _ fact261 fact263 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact280 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic10 _ _ _ _ fact247 fact249 fact245 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
