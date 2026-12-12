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
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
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
import TopologyByExample.Theorems.FortSpaces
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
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
import TopologyByExample.Theorems.SmallClasses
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
theorem fact0 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
theorem fact1 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact0 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
theorem fact2 : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogic70 _ _ fact1 («conditional_rule.alexandroff-duplicate-cardinality-at-most-c» (X := (ℕ → Bool)))
theorem fact3 : Finite Bool :=
  have h9 : Finite Bool := inferInstance
  let : Finite Bool := h9
  (by
    let X := Bool
    let h_finite := h9
    exact (inferInstance))
theorem fact4 : CompactSpace Bool :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact5 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact4 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact6 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact5 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
theorem fact7 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact8 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h15 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h14 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact7 h15
    exact h14
theorem fact9 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact8 («conditional_rule.alexandroff-duplicate-completely-normal» (X := (ℕ → Bool)))
theorem fact10 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact11 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact12 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact11 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact13 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact12 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition14 : Nonempty (ℕ → Bool) := by
  have h24 : Nonempty (ℕ → Bool) := inferInstance
  exact h24
theorem fact15 : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  have _h25 : Nonempty (ℕ → Bool) := condition14
  propLogic92 _ («conditional_rule.alexandroff-duplicate-connected» (X := (ℕ → Bool)))
theorem fact16 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact17 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
theorem fact18 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact19 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact20 : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic67 _ _ fact19 («conditional_rule.alexandroff-duplicate-countable» (X := (ℕ → Bool)))
theorem fact21 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
theorem fact22 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact23 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact24 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact23 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact25 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact26 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact27 : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact26 («conditional_rule.alexandroff-duplicate-countable-tightness» (X := (ℕ → Bool)))
theorem fact28 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 _ _ fact21 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact29 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact30 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact31 : T2Space Bool :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact32 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact31 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact33 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact32 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
theorem fact34 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact35 : SeqCompactSpace Bool :=
  propLogic11 _ _ _ fact4 fact34 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact36 : SeqCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact35 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact37 : ¬(Finite (ℕ → Bool)) :=
  propLogic8 _ _ fact19 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact38 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic13 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic67 _ _ fact38 («conditional_rule.alexandroff-duplicate-sequentially-discrete» (X := (ℕ → Bool)))
theorem fact40 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic19 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact41 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic12 _ _ _ fact36 fact37 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
theorem fact42 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact41 («conditional_rule.alexandroff-duplicate-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
theorem fact43 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic51 _ _ _ _ fact13 fact33 fact42 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact44 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic67 _ _ fact37 («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
theorem fact45 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
theorem fact46 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 _ _ fact21 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic8 _ _ fact21 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic9 _ _ fact47 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact49 : LindelofSpace (ℕ → Bool) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact50 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact49 («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
theorem fact51 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic18 _ _ _ fact50 fact47 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact53 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic26 _ _ _ fact50 fact46 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact54 : TopologyByExample.RadialSpace (ℕ → Bool) := by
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
    have h91 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic2 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact7 h92
    exact h91
theorem fact55 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact54 («conditional_rule.alexandroff-duplicate-radial» (X := (ℕ → Bool)))
theorem fact56 : ¬(Subsingleton Bool) :=
  have h97 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h97
  (by
    let X := Bool
    let h_nontrivial := h97
    exact (not_subsingleton X))
theorem fact57 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact56 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact58 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic67 _ _ fact57 («conditional_rule.alexandroff-duplicate-scattered» (X := (ℕ → Bool)))
theorem fact59 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic70 _ _ fact36 («conditional_rule.alexandroff-duplicate-sequentially-compact» (X := (ℕ → Bool)))
theorem fact60 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic27 _ _ _ fact45 fact2 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2))
theorem fact61 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
theorem fact62 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.containsBetaNat
theorem fact63 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic85 _ _ fact62 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact64 : CompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.compactSpace
theorem fact65 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic85 _ _ fact62 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact66 : PreconnectedSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.preconnectedSpace
theorem fact67 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.weightAtMostContinuum
theorem fact68 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic29 _ _ _ fact67 fact63 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact69 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineIdentifiedPair.not_countableChainCondition
theorem fact70 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact69 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact71 : ¬(Countable TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact72 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic64 _ _ fact62 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact73 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact69 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact74 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact68 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact75 : ¬(TopologyByExample.FSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_fSpace
theorem fact76 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 _ _ fact75 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact77 : ¬(Finite TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact75 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact78 : T2Space TopologyByExample.BetaHalfLineIdentifiedPair.Space := TopologyByExample.BetaHalfLineIdentifiedPair.t2Space
theorem fact79 : T1Space TopologyByExample.BetaHalfLineIdentifiedPair.Space :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact80 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic83 _ _ _ _ fact64 fact79 fact63 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact81 : ¬(SequentialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact72 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact82 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 _ _ fact81 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact83 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineIdentifiedPair.Space) := TopologyByExample.BetaHalfLineIdentifiedPair.not_hasNontrivialConvergentSequence
theorem fact84 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic29 _ _ _ fact78 fact65 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact85 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact86 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic93 _ _ _ fact62 fact78 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact87 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic9 _ _ fact86 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact88 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := by
  have h141 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space)
  have h140 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaHalfLineIdentifiedPair.Space _ o.toPreorder) fact65 h141
  exact h140
theorem fact89 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 _ _ _ fact64 fact73 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact90 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic8 _ _ fact65 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact91 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic86 _ _ _ _ fact64 fact78 fact86 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact92 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic34 _ _ _ fact64 fact86 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact93 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineIdentifiedPair.Space) :=
  propLogic21 _ _ _ fact66 fact87 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineIdentifiedPair.Space)))
theorem fact94 : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
theorem fact95 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
theorem fact96 : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
theorem fact97 : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
theorem fact98 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact97 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact99 : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ _ fact96 fact98 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact100 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic82 _ _ _ _ _ fact94 fact95 fact96 fact99 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4))
theorem fact101 : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogic85 _ _ fact100 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact102 : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic85 _ _ fact100 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact103 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic6 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact104 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact105 : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
theorem fact106 : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
theorem fact107 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ _ fact106 fact101 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact108 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact97 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact109 : ¬(Countable TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ fact108 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact110 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic64 _ _ fact100 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact111 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 _ _ _ fact95 fact98 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact112 : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ fact111 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact113 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact107 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact114 : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact97 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact115 : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic18 _ _ _ fact105 fact114 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact116 : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact117 : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic83 _ _ _ _ fact95 fact116 fact101 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact118 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic94 _ _ _ _ fact94 fact104 fact96 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact119 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic12 _ _ _ fact116 fact118 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem fact120 : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic84 _ _ _ fact119 fact112 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact121 : ¬(HereditarilyLindelofSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact97 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact122 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic29 _ _ _ fact96 fact102 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact123 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic9 _ _ fact108 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact124 : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact114 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact125 : SigmaCompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact126 : LindelofSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact127 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h207 : (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h206 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) fact102 h207
  exact h206
theorem fact128 : ParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact129 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic26 _ _ _ fact126 fact121 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact130 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic93 _ _ _ fact100 fact96 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact131 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic86 _ _ _ _ fact95 fact96 fact130 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact132 : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic21 _ _ _ fact105 fact124 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact133 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic35 _ _ _ _ fact128 fact96 fact132 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact134 : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic8 _ _ fact110 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact135 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
theorem fact136 : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic85 _ _ fact135 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact137 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
theorem fact138 : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic85 _ _ fact135 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact139 : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
theorem fact140 : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
theorem fact141 : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact142 : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic95 _ _ _ _ _ fact137 fact139 fact141 fact136 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h4 := h4))
theorem fact143 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ fact142 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact144 : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic93 _ _ _ fact135 fact139 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact145 : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic34 _ _ _ fact137 fact144 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact146 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic64 _ _ fact135 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact147 : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
theorem fact148 : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact147 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact149 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
theorem fact150 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic90 _ _ _ fact148 fact149 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact151 : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact138 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact152 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact153 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic18 _ _ _ fact141 fact152 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact154 : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ fact147 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact155 : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact156 : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic83 _ _ _ _ fact137 fact155 fact136 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact157 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic29 _ _ _ fact139 fact138 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact158 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact146 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact159 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h259 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h258 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) fact138 h259
  exact h258
theorem fact160 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic86 _ _ _ _ fact137 fact139 fact144 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact161 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic34 _ _ _ fact137 fact144 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact162 : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ fact146 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact163 : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
theorem fact164 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem fact165 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic70 _ _ fact164 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact166 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic57 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact167 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
theorem fact168 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ fact167 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ fact168 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact170 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact171 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ fact170 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact172 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic67 _ _ fact171 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact173 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact174 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact175 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic70 _ _ fact174 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact176 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
theorem fact177 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact178 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic70 _ _ fact177 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact179 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic29 _ _ _ fact178 fact172 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact180 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact181 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ fact180 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact182 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ fact181 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact183 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic18 _ _ _ fact175 fact182 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
theorem fact184 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact185 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact186 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact187 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact188 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact189 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact190 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic68 _ _ _ fact185 fact189 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact191 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact192 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic10 _ _ fact191 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact193 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 _ _ fact176 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact194 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic70 _ _ fact173 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact195 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic8 _ _ fact176 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact196 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact197 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact198 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic69 _ _ _ fact184 fact197 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact199 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact200 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic72 _ _ _ _ fact197 fact184 fact199 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact201 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
theorem fact202 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact203 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact204 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact205 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
theorem fact206 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact203 fact204 fact205 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3))
theorem fact207 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
theorem fact208 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic24 _ _ _ fact207 fact204 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact209 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
theorem fact210 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact211 : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact205 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact212 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact202 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact213 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ _ _ fact203 fact204 fact212 fact206 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact214 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact215 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact216 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact217 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact205 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact218 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact217 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact219 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic18 _ _ _ fact203 fact218 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact220 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact213 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact221 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic13 _ _ _ fact212 fact219 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact222 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic19 _ _ _ fact204 fact221 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact223 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic20 _ _ _ _ _ fact203 fact204 fact218 fact210 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact224 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact225 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic83 _ _ _ _ fact203 fact224 fact206 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition226 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h359 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h359
theorem fact227 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h360 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition226
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic22 _ _ _ fact224 fact221 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem fact229 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact230 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic63 _ _ _ _ fact204 fact229 fact206 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact231 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact230 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact232 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic9 _ _ fact217 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact233 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h373 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h372 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic30 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) fact215 fact225 h373
  exact h372
theorem fact234 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact225 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact235 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact236 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact216 fact225 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact237 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact209 fact232 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact238 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35 _ _ _ _ fact235 fact204 fact237 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact239 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic27 _ _ _ fact214 fact216 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact240 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ _ fact209 fact219 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact241 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic8 _ _ fact240 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact242 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic57 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact243 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact244 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact245 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact243 fact244 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact246 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact245 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact247 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem fact248 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact247 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem fact249 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact248 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact250 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic10 _ _ fact249 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
theorem fact251 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact252 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h403 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h402 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact246 h403
  exact h402
theorem fact253 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact254 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact255 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic70 _ _ fact254 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact256 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact257 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact258 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact259 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic69 _ _ _ fact257 fact258 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact260 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic24 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact261 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic27 _ _ _ fact243 fact260 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact262 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic72 _ _ _ _ fact258 fact257 fact261 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact263 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact264 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact265 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic28 _ _ _ _ fact257 fact264 fact258 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact266 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic73 _ _ _ fact265 fact258 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact267 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem fact268 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem fact269 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact270 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact271 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact272 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic24 _ _ _ fact270 fact271 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact273 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem fact274 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem fact275 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact274 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact276 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact275 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact277 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic19 _ _ _ fact273 fact276 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact278 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact279 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem fact280 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact279 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact281 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact280 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact282 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact283 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact284 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact283 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact285 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact286 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem fact287 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact286 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact288 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact279 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact289 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem fact290 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic13 _ _ _ fact282 fact287 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact291 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic19 _ _ _ fact271 fact290 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact292 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact293 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic20 _ _ _ _ _ fact269 fact271 fact292 fact278 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem fact294 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact295 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic22 _ _ _ fact294 fact290 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem fact296 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic9 _ _ fact280 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact297 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic8 _ _ fact274 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact298 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h469 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h466 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic34 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) fact268 fact297 h469
  exact h466
theorem fact299 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic21 _ _ _ fact285 fact274 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact300 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact301 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic27 _ _ _ fact283 fact285 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact302 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic31 _ _ _ _ fact269 fact271 fact267 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
theorem fact303 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact304 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h480 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h479 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact303 h480
    exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition305 : Nonempty TopologyByExample.DoubleArrow := by
  have h481 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h481
theorem fact306 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h482 : Nonempty TopologyByExample.DoubleArrow := condition305
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact307 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h489 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h488 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact303 h489
    exact h488
theorem fact308 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact309 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h490 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h487 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic23 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact304 fact307 fact308 h490
    exact h487
theorem fact310 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact311 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact310 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact312 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact313 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact314 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact304 fact313 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact315 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact316 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic25 _ _ _ _ _ fact309 fact311 fact314 fact315 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact317 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact316 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact318 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact319 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact304 fact313 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact320 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact321 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic97 _ _ fact320 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact322 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic57 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact323 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact324 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact325 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic0 _ _ fact324 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact326 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact327 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact326 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
theorem fact328 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact329 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic19 _ _ _ fact310 fact328 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact330 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic19 _ _ _ fact310 fact329 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact331 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact330 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact332 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h526 : Nonempty TopologyByExample.DoubleArrow := condition305
  propLogic92 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact333 : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic18 _ _ _ fact321 fact332 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact334 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic18 _ _ _ fact311 fact329 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact335 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact334 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact336 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h534 : Nonempty TopologyByExample.DoubleArrow := condition305
  propLogic92 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem fact337 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact308 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact338 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact339 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h541 : Nonempty TopologyByExample.DoubleArrow := condition305
  propLogic57 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)))
theorem fact340 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic49 _ _ fact329 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact341 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact342 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h548 : Nonempty TopologyByExample.DoubleArrow := condition305
  propLogic92 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.DoubleArrow)))
theorem fact343 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic49 _ _ fact328 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact344 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact345 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact344 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact346 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact347 : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogic27 _ _ _ fact345 fact346 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact348 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact347 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact349 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
