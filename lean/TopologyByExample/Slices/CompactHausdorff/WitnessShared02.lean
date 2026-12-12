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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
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
public import TopologyByExample.Theorems.PointGames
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
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
theorem fact1 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic6 _ _ fact0 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
theorem fact2 : Finite Bool :=
  have h6 : Finite Bool := inferInstance
  let : Finite Bool := h6
  (by
    let X := Bool
    let h_finite := h6
    exact (inferInstance))
theorem fact3 : CompactSpace Bool :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact4 : CompactSpace (ℕ → Bool) :=
  propLogic44 _ _ fact3 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact5 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h10 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h9 : CompletelyNormalSpace (ℕ → Bool) := propLogic6 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5 h10
    exact h9
theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact8 : CompletelyRegularSpace Bool :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact9 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic44 _ _ fact8 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact10 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact11 : ¬(Subsingleton Bool) :=
  have h19 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h19
  (by
    let X := Bool
    let h_nontrivial := h19
    exact (not_subsingleton X))
theorem fact12 : ¬(PreconnectedSpace Bool) :=
  propLogic85 _ _ _ fact10 fact11 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact13 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic57 _ _ fact12 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact14 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
theorem fact15 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact16 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic47 _ _ _ fact3 fact15 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact17 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact18 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact19 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact20 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact21 : SecondCountableTopology Bool :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact22 : TopologicalSpace.SeparableSpace Bool :=
  propLogic5 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact23 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic44 _ _ fact22 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact24 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact23 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
theorem fact25 : SecondCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ fact21 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact26 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact27 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact28 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic45 _ _ fact11 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact29 : TopologyByExample.DyadicSpace Bool :=
  propLogic47 _ _ _ fact3 fact15 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)))
theorem fact30 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
theorem fact31 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
theorem fact32 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact33 : ¬(PreirreducibleSpace Bool) :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact34 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic45 _ _ fact33 («conditional_rule.countable-power-extremally-disconnected» (X := (Bool)))
theorem fact35 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic36 _ _ fact32 («conditional_rule.countable-power-f-space» (X := (Bool)))
theorem fact36 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact37 : FirstCountableTopology Bool :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact38 : FirstCountableTopology (ℕ → Bool) :=
  propLogic44 _ _ fact37 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact39 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
theorem fact40 : TopologyByExample.ScatteredSpace Bool :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact41 : SeqCompactSpace Bool :=
  propLogic18 _ _ _ fact3 fact40 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact42 : SeqCompactSpace (ℕ → Bool) :=
  propLogic44 _ _ fact41 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic22 _ _ _ fact42 fact36 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
theorem fact44 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic44 _ _ fact15 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact45 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
theorem fact46 : LindelofSpace (ℕ → Bool) :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact47 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h85 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h84 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic5 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact5 h85
    exact h84
theorem fact48 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic45 _ _ fact11 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact49 : SequentialSpace (ℕ → Bool) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
theorem fact50 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic19 _ _ _ fact42 fact36 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
theorem fact51 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic18 _ _ _ fact10 fact2 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact52 : T1Space Bool :=
  propLogic5 _ _ fact51 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact53 : T1Space (ℕ → Bool) :=
  propLogic44 _ _ fact52 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact54 : T2Space Bool :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact55 : T2Space (ℕ → Bool) :=
  propLogic44 _ _ fact54 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact56 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic5 _ _ fact21 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact57 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
theorem fact58 : ZeroDimensionalSpace Bool :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact59 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic44 _ _ fact58 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact60 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact61 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic6 _ _ fact60 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact62 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact63 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h113 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h112 : CompactSpace TopologyByExample.DoubleArrow := propLogic6 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact62 h113
    exact h112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact64 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h116 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h115 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic5 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact62 h116
    exact h115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact65 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h117 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h114 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic6 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact64 h117
    exact h114
theorem fact66 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact67 : T2Space TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact68 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic47 _ _ _ fact63 fact67 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact69 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact70 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ fact61 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact71 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact72 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact73 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic20 _ _ _ fact71 fact72 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact74 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic20 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact75 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
theorem fact76 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact77 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h134 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h133 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogic27 (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) fact64 fact71 h134
    exact h133
theorem fact78 : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
theorem fact79 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact80 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact81 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact82 : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogic15 _ _ _ fact81 fact73 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact83 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact76 fact73 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact84 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact85 : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogic21 _ _ _ _ _ fact63 fact67 fact84 fact70 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4))
theorem fact86 : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem fact87 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact81 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact88 : T1Space TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact89 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact90 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleArrow) :=
  propLogic26 _ _ _ fact89 fact80 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact91 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogic28 _ _ _ fact88 fact90 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact92 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact93 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h161 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h160 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic86 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact63 fact64 fact81 h161
    exact h160
theorem fact94 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic47 _ _ _ fact63 fact67 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact95 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic87 _ _ _ _ _ fact93 fact76 fact94 fact88 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact96 : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)))
theorem fact97 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogic26 _ _ _ fact92 fact75 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact98 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h171 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h170 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic30 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact64 fact79 h171
    exact h170
theorem fact99 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact100 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact63 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact101 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogic30 _ _ _ fact81 fact61 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact102 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic41 _ _ _ _ fact67 fact99 fact100 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact103 : TopologyByExample.FSpace Bool :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (Bool)))
theorem fact104 : ¬(TopologyByExample.HasNontrivialConvergentSequence Bool) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (Bool)))
theorem fact105 : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
theorem fact106 : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
theorem fact107 : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
theorem fact108 : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum :=
  propLogic75 _ _ _ _ fact105 fact106 fact107 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact109 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
theorem fact110 : CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic27 _ _ _ fact109 fact106 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact111 : ¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_preconnectedSpace
theorem fact112 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic14 _ _ fact110 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact113 : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
theorem fact114 : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
theorem fact115 : FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic5 _ _ fact107 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact116 : SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact117 : TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact118 : CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact119 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact120 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
theorem fact121 : ¬(HereditarilyLindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact122 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact123 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact124 : SigmaCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact125 : LindelofSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic6 _ _ fact124 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact126 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic10 _ _ _ fact105 fact120 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact127 : ¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic26 _ _ _ fact125 fact121 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact128 : TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact129 : SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic30 _ _ _ fact116 fact118 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact130 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic30 _ _ _ fact107 fact108 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
theorem fact131 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact132 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact133 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact132 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact134 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact135 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact136 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact137 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic13 _ _ _ _ fact134 fact135 fact136 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact138 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact139 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact140 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact141 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact142 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic88 _ _ _ _ fact140 fact135 fact141 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact143 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact144 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact145 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ fact142 fact144 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact146 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic14 _ _ fact138 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact147 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact148 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic10 _ _ _ fact131 fact147 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact149 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact150 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact151 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact150 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact152 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact153 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact154 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ _ fact141 fact147 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact155 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact156 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ _ _ fact134 fact135 fact155 fact146 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4))
theorem fact157 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact158 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic84 _ _ _ _ _ fact134 fact135 fact141 fact147 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact159 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic19 _ _ _ fact149 fact153 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact161 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic28 _ _ _ fact159 fact160 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact162 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact163 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact164 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact134 fact154 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact165 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h279 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h276 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic11 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact133 fact164 h279
  exact h276
theorem fact166 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact152 fact158 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact167 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact168 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic18 _ _ _ fact134 fact141 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact169 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact170 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
theorem fact171 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact172 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h287 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h286 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic6 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact171 h287
    exact h286
theorem fact173 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
theorem fact174 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic6 _ _ fact173 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact175 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
theorem fact176 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 _ _ fact172 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact177 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
theorem fact178 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic1 _ _ _ fact177 fact169 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact179 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
theorem fact180 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
theorem fact181 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic16 _ _ _ _ fact170 fact179 fact180 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact182 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic65 _ _ _ _ fact170 fact179 fact169 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h299 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h296 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic17 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact171 fact182 h299
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact184 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h301 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h300 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact171 fact182 h301
  exact h300
theorem fact185 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic5 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact186 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact187 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact188 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact189 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic14 _ _ fact188 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact190 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic20 _ _ _ fact179 fact189 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact191 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic24 _ _ _ _ fact174 fact179 fact188 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact192 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic66 _ _ fact188 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact193 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic67 _ _ _ _ fact179 fact177 fact169 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact194 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact195 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h321 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h320 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic68 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact170 fact171 fact182 h321
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact196 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h325 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h324 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic5 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact171 h325
    exact h324
theorem fact197 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic69 _ _ _ _ fact179 fact196 fact169 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact198 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact199 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact200 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic10 _ _ _ fact185 fact182 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact201 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h333 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h332 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) fact171 fact185 h333
    exact h332
theorem fact202 : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
theorem fact203 : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogic6 _ _ fact202 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1))
theorem fact204 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact205 : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h337 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h336 : CompactSpace TopologyByExample.LexicographicSquare := propLogic6 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) fact204 h337
    exact h336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact206 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h340 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h339 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic5 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, letI := o; OrderTopology TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact204 h340
    exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact207 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h341 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h338 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogic6 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact206 h341
    exact h338
theorem fact208 : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
theorem fact209 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogic14 _ _ fact203 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)))
theorem fact210 : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicSquare) := TopologyByExample.ProximalSpace.not_lex_square
theorem fact211 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (TopologyByExample.LexicographicSquare)))
theorem fact212 : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
theorem fact213 : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
theorem fact214 : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact213 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)))
theorem fact215 : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)))
theorem fact216 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)))
theorem fact217 : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact205 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact218 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.CozeroMore.not_lex_square
theorem fact219 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact220 : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h359 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h358 : T2Space TopologyByExample.LexicographicSquare := propLogic5 (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) fact206 h359
    exact h358
theorem fact221 : T1Space TopologyByExample.LexicographicSquare :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition222 : Nonempty TopologyByExample.LexicographicSquare := by
  have h361 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  exact h361
theorem fact223 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare :=
  have _h362 : Nonempty TopologyByExample.LexicographicSquare := condition222
  propLogic6 _ _ fact221 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact224 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h365 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h364 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogic86 (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) fact205 fact206 fact213 h365
    exact h364
theorem fact225 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
theorem fact226 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact225 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
theorem fact227 : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
theorem fact228 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicSquare)))
theorem fact229 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicSquare)))
theorem fact230 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact205 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact231 : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)))
theorem fact232 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic10 _ _ _ fact227 fact228 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicSquare)))
theorem fact233 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic64 _ _ _ _ fact230 fact220 fact232 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)))
theorem fact234 : ¬(SecondCountableTopology TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ fact225 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact235 : SeqCompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h385 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicSquare) → (SeqCompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicSquare := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicSquare)
    have h384 : SeqCompactSpace TopologyByExample.LexicographicSquare := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicSquare) fact206 fact217 h385
    exact h384
theorem fact236 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogic30 _ _ _ fact213 fact203 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
theorem fact237 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem fact238 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic6 _ _ fact237 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem fact239 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact240 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic14 _ _ fact238 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact241 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact242 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic89 _ _ _ fact241 fact239 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact243 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact244 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact245 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic27 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact246 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact247 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact248 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic6 _ _ fact247 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact249 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic30 _ _ _ fact241 fact245 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact250 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic41 _ _ _ _ fact243 fact248 fact244 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact251 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
theorem fact252 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
theorem fact253 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
theorem fact254 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact255 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
theorem fact256 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic47 _ _ _ fact253 fact255 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact257 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact258 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact259 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic18 _ _ _ fact253 fact255 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact260 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact261 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic5 _ _ fact251 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact262 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
theorem fact263 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic41 _ _ _ _ fact255 fact260 fact261 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
