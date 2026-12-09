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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.Realcompact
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp2 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp3 := (ℕ → Bool) × (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp4 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp5 := (Circle) × (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp6 := (Circle) ⊕ (OnePoint TopologyByExample.LongRay)
private noncomputable abbrev sp7 := OnePoint TopologyByExample.LongRay
private theorem fact0 : ¬(Finite (sp3)) :=
  have _h2 : Nonempty (ℕ → Bool) := inferInstance
  have _h3 : Nonempty (sp7) := inferInstance
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact1 : ¬(Countable (sp3)) :=
  have _h6 : Nonempty (ℕ → Bool) := inferInstance
  have _h7 : Nonempty (sp7) := inferInstance
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact2 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
private theorem fact3 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic0 _ _ fact2 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1))
private theorem fact4 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic40 _ _ fact3 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)))
private theorem fact5 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic57 _ _ _ Shared02.fact76 fact4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact6 : CompactSpace (sp7) :=
  propLogic41 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
private theorem fact7 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact8 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h21 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h20 : T2Space TopologyByExample.LongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact7 h21
    exact h20
private theorem fact9 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact10 : T2Space (sp7) :=
  propLogic45 _ _ _ fact8 fact9 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact11 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic10 _ _ _ _ fact6 fact10 fact4 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp7)) (h3 := h3))
private theorem fact12 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic57 _ _ _ Shared02.fact131 fact11 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact13 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact14 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic43 _ _ fact13 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp7)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h30 : Nonempty (ℕ → Bool) := inferInstance
  have _h31 : Nonempty (sp7) := inferInstance
  propLogic89 _ _ _ fact15 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact17 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact18 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact19 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic42 _ _ fact18 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact20 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h38 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ fact19 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact21 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic42 _ _ fact17 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact22 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h43 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ fact21 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact23 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact24 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact25 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact26 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact27 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic27 _ _ _ fact25 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact28 : ¬(FirstCountableTopology (sp7)) :=
  propLogic44 _ _ _ fact23 fact27 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact29 : ¬(FirstCountableTopology (sp3)) :=
  have _h54 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ fact28 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact30 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact31 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := by
  have h59 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp7)) → (FirstCountableTopology (sp7)) := by
    clear * - 
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp7))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp7))
  have h58 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := propLogic17 (TopologyByExample.CountablyTightSpace (sp7)) (FirstCountableTopology (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact30 fact28 h59
  exact h58
private theorem fact32 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic160 _ _ _ _ _ _ _ Shared03.fact220 fact31 Shared02.fact114 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact33 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact34 : ¬(SequentialSpace (sp7)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
private theorem fact35 : ¬(SequentialSpace (sp3)) :=
  have _h63 : Nonempty (ℕ → Bool) := inferInstance
  have _h64 : Nonempty (sp7) := inferInstance
  propLogic64 _ _ _ fact34 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact36 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h67 : Nonempty (ℕ → Bool) := inferInstance
  have _h68 : Nonempty (sp7) := inferInstance
  propLogic64 _ _ _ fact31 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact37 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact38 : SeqCompactSpace (sp7) :=
  propLogic88 _ _ fact37 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
private theorem fact39 : SeqCompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact231 fact38 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact40 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h75 : Nonempty (ℕ → Bool) := inferInstance
  have _h76 : Nonempty (sp7) := inferInstance
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact41 : T2Space (sp3) :=
  propLogic57 _ _ _ Shared03.fact227 fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact42 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact41 fact39 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact43 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h83 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ fact14 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact44 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic27 _ _ _ fact25 fact26 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact45 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic43 _ _ fact44 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h90 : Nonempty (ℕ → Bool) := inferInstance
  have _h91 : Nonempty (sp7) := inferInstance
  propLogic64 _ _ _ fact45 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic60 _ _ _ _ _ _ _ _ _ fact14 Shared03.fact220 Shared03.fact223 Shared03.fact225 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic42 _ _ fact48 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h100 : Nonempty (ℕ → Bool) := inferInstance
  have _h101 : Nonempty (sp7) := inferInstance
  propLogic64 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h104 : Nonempty (ℕ → Bool) := inferInstance
  have _h105 : Nonempty (sp7) := inferInstance
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact52 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact53 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact54 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact55 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
private theorem fact56 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic43 _ _ fact55 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h116 : Nonempty (ℕ → Bool) := inferInstance
  have _h117 : Nonempty (sp7) := inferInstance
  propLogic89 _ _ _ fact56 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact58 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h120 : Nonempty (sp7) := inferInstance
  propLogic43 _ _ Shared02.fact113 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact59 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h123 : Nonempty (ℕ → Bool) := inferInstance
  have _h124 : Nonempty (sp7) := inferInstance
  propLogic161 _ _ _ Shared02.fact115 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h127 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h126 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact47 h127
  exact h126
private theorem fact61 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact62 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h131 : Nonempty (ℕ → Bool) := inferInstance
  have _h132 : Nonempty (sp7) := inferInstance
  propLogic89 _ _ _ fact61 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact63 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7)))
private theorem fact64 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7)))
private theorem fact65 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)))
private theorem fact66 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h141 : Nonempty (ℕ → Bool) := inferInstance
  have _h142 : Nonempty (sp7) := inferInstance
  propLogic89 _ _ _ fact65 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact67 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h145 : Nonempty (ℕ → Bool) := inferInstance
  have _h146 : Nonempty (sp7) := inferInstance
  propLogic89 _ _ _ fact64 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact68 : ¬(PreconnectedSpace (sp3)) :=
  have _h149 : Nonempty (ℕ → Bool) := inferInstance
  have _h150 : Nonempty (sp7) := inferInstance
  propLogic67 _ _ _ Shared02.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact69 : CompactSpace (sp3) :=
  propLogic57 _ _ _ Shared03.fact211 fact6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact70 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
private theorem fact71 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact72 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact73 : ¬(Finite (sp1)) :=
  propLogic98 _ _ _ fact72 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact74 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem fact75 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic39 _ _ fact74 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact76 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic3 _ _ fact75 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact77 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact78 : ¬(Countable (sp1)) :=
  propLogic98 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact79 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ fact75 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact80 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic98 _ _ _ fact70 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact81 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic39 _ _ fact74 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact82 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact83 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact82 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact84 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic98 _ _ _ fact83 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact85 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
private theorem fact86 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact87 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact88 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact87 fact70 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic98 _ _ _ fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact90 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
private theorem fact91 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact92 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact91 Shared00.fact163 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact93 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact94 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact95 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic29 _ _ _ _ fact93 fact94 fact75 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact96 : ¬(FirstCountableTopology (sp1)) :=
  propLogic98 _ _ _ fact95 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact97 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic82 _ _ _ _ _ fact93 fact94 fact91 fact75 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact98 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic98 _ _ _ fact97 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic52 _ _ fact74 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact100 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact101 : ¬(SequentialSpace (sp1)) :=
  propLogic98 _ _ _ fact100 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact102 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic98 _ _ _ fact99 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact103 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic82 _ _ _ _ _ fact93 fact94 fact91 fact75 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact104 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic98 _ _ _ fact103 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact105 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic70 _ _ _ fact74 fact94 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact106 : ¬(SeqCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact105 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic84 _ _ _ fact90 fact72 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact108 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic106 _ _ _ fact107 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact109 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic106 _ _ _ fact74 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact110 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic98 _ _ _ fact82 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact94 fact81 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact112 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic98 _ _ _ fact111 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact113 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic98 _ _ _ fact81 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact114 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact115 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic98 _ _ _ fact114 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic15 _ _ _ _ fact93 fact94 fact105 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact117 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic98 _ _ _ fact116 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact194 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact119 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic28 _ _ _ _ fact86 fact94 fact107 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact120 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact121 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic98 _ _ _ fact120 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact122 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic98 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h254 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h253 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) fact81 h254
  exact h253
private theorem fact124 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact93 Shared00.fact152 fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact125 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact170 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact126 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact91 fact83 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact127 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact126 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact128 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic98 _ _ _ fact128 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact130 : ¬(PreconnectedSpace (sp1)) :=
  have _h267 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have _h268 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact131 : CompactSpace (sp1) :=
  propLogic100 _ _ _ fact93 Shared00.fact152 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact132 : T2Space (sp1) :=
  propLogic100 _ _ _ fact94 Shared00.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact133 : ¬(Finite (sp6)) :=
  propLogic98 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (Circle)) (Y := (sp7)))
private theorem fact134 : ¬(Countable (sp6)) :=
  propLogic98 _ _ _ Shared03.fact84 («conditional_rule.sum-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact135 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact72 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic100 _ _ _ Shared03.fact108 fact11 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic96 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact138 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic96 _ _ _ fact19 («conditional_rule.sum-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact139 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ fact21 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (sp7)))
private theorem fact140 : ¬(FirstCountableTopology (sp6)) :=
  propLogic96 _ _ _ fact28 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact141 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic96 _ _ _ fact63 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (sp7)))
private theorem fact142 : ¬(SequentialSpace (sp6)) :=
  propLogic96 _ _ _ fact34 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (sp7)))
private theorem fact143 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic96 _ _ _ fact31 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : TopologyByExample.RadialSpace (sp7) := by
  first
  | infer_instance
  |
    have h298 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp7)) := by
      clear * - 
      let X : Type _ := sp7
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp7))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp7))
    have h297 : TopologyByExample.RadialSpace (sp7) := propLogic1 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (TopologyByExample.RadialSpace (sp7)) fact30 h298
    exact h297
private theorem fact145 : TopologyByExample.RadialSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact103 fact144 («conditional_rule.sum-radial» (X := (Circle)) (Y := (sp7)))
private theorem fact146 : SeqCompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact106 fact38 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact147 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic106 _ _ _ Shared03.fact97 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h308 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h307 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact7 h308
    exact h307
private theorem fact149 : CompletelyNormalSpace (sp7) :=
  propLogic86 _ _ _ _ fact148 fact8 fact9 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
private theorem fact150 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic13 _ _ fact149 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp7)))
private theorem fact151 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic103 _ _ _ Shared03.fact78 fact150 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (sp7)))
private theorem fact152 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic96 _ _ _ fact14 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact153 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic96 _ _ _ fact45 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (sp7)))
private theorem fact154 : CompletelyNormalSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact74 fact149 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact155 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic96 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact156 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact104 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact109 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact158 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic98 _ _ _ Shared03.fact96 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (sp7)))
private theorem fact159 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact98 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (sp7)))
private theorem fact160 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact68 fact6 Shared03.fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact161 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic96 _ _ _ fact61 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact162 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic96 _ _ _ fact65 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact163 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic96 _ _ _ fact64 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact164 : ¬(PreconnectedSpace (sp6)) :=
  have _h337 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h338 : Nonempty (sp7) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (sp7)))
private theorem fact165 : CompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact68 fact6 («conditional_rule.sum-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact166 : T2Space (sp6) :=
  propLogic100 _ _ _ Shared03.fact70 fact10 («conditional_rule.sum-t2» (X := (Circle)) (Y := (sp7)))
private theorem fact167 : ¬(Finite (sp0)) :=
  propLogic98 _ _ _ fact72 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact168 : ¬(Countable (sp0)) :=
  propLogic98 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact169 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ fact75 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact170 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic98 _ _ _ fact70 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact171 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic98 _ _ _ fact83 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact172 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic98 _ _ _ fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact173 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ fact91 Shared02.fact279 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact174 : ¬(FirstCountableTopology (sp0)) :=
  propLogic98 _ _ _ fact95 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact175 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic98 _ _ _ fact97 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact176 : ¬(SequentialSpace (sp0)) :=
  propLogic98 _ _ _ fact100 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact177 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic98 _ _ _ fact99 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact178 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic98 _ _ _ fact103 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact179 : ¬(SeqCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact105 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact180 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic106 _ _ _ fact107 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact181 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic106 _ _ _ fact74 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact182 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic98 _ _ _ fact82 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact183 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic98 _ _ _ fact111 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact184 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic98 _ _ _ fact81 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact185 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic98 _ _ _ fact114 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact186 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic98 _ _ _ fact116 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact187 : ZeroDimensionalSpace (sp0) :=
  propLogic100 _ _ _ fact85 Shared01.fact118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact188 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic98 _ _ _ fact120 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact189 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic98 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact190 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact93 Shared02.fact271 fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact191 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic96 _ _ _ Shared01.fact93 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact192 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact126 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact193 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic98 _ _ _ fact128 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact194 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact195 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact196 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic110 _ _ _ fact85 fact195 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact197 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact198 : TotallyDisconnectedSpace (sp0) :=
  propLogic100 _ _ _ fact197 Shared02.fact310 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact199 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ _ fact91 fact71 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact200 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact201 : ¬(DiscreteTopology (sp0)) :=
  propLogic98 _ _ _ fact200 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact202 : ¬(PreconnectedSpace (sp0)) :=
  propLogic24 _ _ _ fact198 fact201 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)))
private theorem fact203 : CompactSpace (sp0) :=
  propLogic100 _ _ _ fact93 Shared02.fact271 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact204 : T2Space (sp0) :=
  propLogic100 _ _ _ fact94 Shared02.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact205 : ¬(Finite (sp4)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact206 : ¬(Countable (sp4)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact207 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact76 fact4 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact208 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic119 _ _ _ Shared02.fact131 fact11 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact209 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic89 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact210 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic89 _ _ _ fact19 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact211 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ fact21 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact212 : ¬(FirstCountableTopology (sp4)) :=
  propLogic89 _ _ _ fact28 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact213 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic89 _ _ _ fact63 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact214 : ¬(SequentialSpace (sp4)) :=
  propLogic89 _ _ _ fact34 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact215 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic89 _ _ _ fact31 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact216 : TopologyByExample.RadialSpace (sp4) :=
  propLogic119 _ _ _ Shared02.fact121 fact144 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact217 : SeqCompactSpace (sp4) :=
  propLogic119 _ _ _ Shared03.fact231 fact38 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact218 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact219 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic121 _ _ _ Shared02.fact89 fact150 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact220 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic89 _ _ _ fact14 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact221 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic89 _ _ _ fact45 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact222 : CompletelyNormalSpace (sp4) :=
  propLogic119 _ _ _ Shared02.fact81 fact149 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact223 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic89 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic89 _ _ _ fact56 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact226 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact227 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h467 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp7
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h466 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic154 (CompactSpace (sp7)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact211 fact6 Shared02.fact80 fact30 h467
    exact h466
private theorem fact229 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic89 _ _ _ fact61 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact230 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic89 _ _ _ fact65 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact231 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic89 _ _ _ fact64 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact232 : ¬(PreconnectedSpace (sp4)) :=
  have _h475 : Nonempty (ℕ → Bool) := inferInstance
  have _h476 : Nonempty (sp7) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact233 : CompactSpace (sp4) :=
  propLogic119 _ _ _ Shared03.fact211 fact6 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact234 : T2Space (sp4) :=
  propLogic119 _ _ _ Shared03.fact227 fact10 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact235 : ¬(Finite (sp2)) :=
  propLogic67 _ _ _ fact72 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact236 : ¬(Countable (sp2)) :=
  propLogic67 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact237 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ fact75 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact238 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic67 _ _ _ fact70 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact239 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic67 _ _ _ fact83 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact240 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic67 _ _ _ fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact241 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic119 _ _ _ fact91 Shared03.fact323 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact242 : ¬(FirstCountableTopology (sp2)) :=
  propLogic67 _ _ _ fact95 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact243 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic67 _ _ _ fact97 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact244 : ¬(SequentialSpace (sp2)) :=
  propLogic67 _ _ _ fact100 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic67 _ _ _ fact99 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact246 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic67 _ _ _ fact103 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(SeqCompactSpace (sp2)) :=
  propLogic67 _ _ _ fact105 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact248 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic120 _ _ _ fact107 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact249 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic120 _ _ _ fact74 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact250 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic67 _ _ _ fact82 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic67 _ _ _ fact111 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic67 _ _ _ fact81 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic67 _ _ _ fact114 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic67 _ _ _ fact116 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic89 _ _ _ Shared03.fact337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact256 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic67 _ _ _ fact120 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic67 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ fact93 Shared03.fact320 fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact259 : TopologyByExample.DyadicSpace (sp2) :=
  propLogic119 _ _ _ fact90 Shared03.fact326 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic67 _ _ _ fact126 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic67 _ _ _ fact128 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(PreconnectedSpace (sp2)) :=
  have _h537 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  have h539 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h539
  have h540 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h540
  have _h538 : Nonempty (Circle × Circle) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact263 : CompactSpace (sp2) :=
  propLogic119 _ _ _ fact93 Shared03.fact320 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact264 : T2Space (sp2) :=
  propLogic119 _ _ _ fact94 Shared03.fact335 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact265 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact266 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic24 _ _ _ fact85 fact265 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact267 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact119 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact268 : ¬(Finite (sp5)) :=
  have _h553 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h554 : Nonempty (sp7) := inferInstance
  propLogic98 _ _ _ Shared03.fact81 («conditional_rule.product-finite» (X := (Circle)) (Y := (sp7)))
private theorem fact269 : ¬(Countable (sp5)) :=
  have _h557 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h558 : Nonempty (sp7) := inferInstance
  propLogic98 _ _ _ Shared03.fact84 («conditional_rule.product-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact270 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic20 _ _ _ Shared03.fact72 fact4 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact271 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic20 _ _ _ Shared03.fact108 fact11 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact272 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h565 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h566 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ fact15 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact273 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h569 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ fact19 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact274 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h572 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ fact21 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact275 : ¬(FirstCountableTopology (sp5)) :=
  have _h575 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ fact28 («conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact276 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic162 _ _ _ _ _ _ _ Shared03.fact107 fact31 Shared03.fact97 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact277 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact278 : ¬(SequentialSpace (sp5)) :=
  have _h582 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h583 : Nonempty (sp7) := inferInstance
  propLogic97 _ _ _ fact34 («conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact279 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h586 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h587 : Nonempty (sp7) := inferInstance
  propLogic97 _ _ _ fact31 («conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact280 : SeqCompactSpace (sp5) :=
  propLogic20 _ _ _ Shared03.fact106 fact38 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact281 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h592 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h593 : Nonempty (sp7) := inferInstance
  propLogic106 _ _ _ Shared03.fact97 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact282 : T2Space (sp5) :=
  propLogic20 _ _ _ Shared03.fact70 fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact283 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic2 _ _ _ fact282 fact280 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact284 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h600 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic43 _ _ fact14 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact285 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h603 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h604 : Nonempty (sp7) := inferInstance
  propLogic97 _ _ _ fact45 («conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact286 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic159 _ _ _ _ _ _ _ _ _ fact14 Shared03.fact107 Shared03.fact71 Shared03.fact82 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact287 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h609 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h610 : Nonempty (sp7) := inferInstance
  propLogic97 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h613 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h614 : Nonempty (sp7) := inferInstance
  propLogic98 _ _ _ Shared03.fact104 («conditional_rule.product-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h617 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h618 : Nonempty (sp7) := inferInstance
  propLogic98 _ _ _ Shared03.fact109 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact290 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h621 : Nonempty (sp7) := inferInstance
  propLogic43 _ _ Shared03.fact96 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact291 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h624 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h625 : Nonempty (sp7) := inferInstance
  propLogic107 _ _ _ Shared03.fact98 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact292 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h628 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h629 : Nonempty (sp7) := inferInstance
  propLogic108 _ _ _ _ _ Shared03.fact68 Shared03.fact101 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact293 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h632 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h633 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ fact61 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact294 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h636 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h637 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ fact65 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact295 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h640 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h641 : Nonempty (sp7) := inferInstance
  propLogic96 _ _ _ fact64 («conditional_rule.product-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact296 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
private theorem fact297 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
private theorem fact298 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
private theorem fact299 : PreconnectedSpace (sp7) :=
  propLogic163 _ _ _ fact26 fact53 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
private theorem fact300 : PreconnectedSpace (sp5) :=
  propLogic20 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact301 : CompactSpace (sp5) :=
  propLogic20 _ _ _ Shared03.fact68 fact6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact302 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact303 : ¬(Finite (sp7)) :=
  propLogic42 _ _ fact302 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.LongRay)))
private theorem fact304 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact305 : ¬(Countable (sp7)) :=
  propLogic42 _ _ fact304 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)))
private theorem fact306 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact24 fact302 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem fact307 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)))
private theorem fact308 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
private theorem fact309 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact310 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact309 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic21 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
private theorem fact312 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic42 _ _ fact311 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
private theorem fact313 : ¬(PreirreducibleSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact314 : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic5 _ _ _ fact53 fact313 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LongRay)))
private theorem fact315 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic43 _ _ fact314 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact316 : CompletelyRegularSpace (sp7) :=
  propLogic87 _ _ _ _ fact8 fact9 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
private theorem fact317 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic28 _ _ _ _ fact316 fact10 fact307 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)))
-- 0011000000001100000000000000: product(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) := ⟨fact0, fact1, fact5, fact12, fact16, fact20, fact22, fact29, fact33, fact35, fact36, fact32, fact39, fact40, fact42, fact43, fact46, fact47, fact50, fact51, fact57, fact58, fact59, fact60, fact62, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (12300 : Nat).testBit i.val) :=
  Core.mk_realises 12300 (dec_false fact0) (dec_false fact1) (dec_true fact5) (dec_true fact12) (dec_false fact16) (dec_false fact20) (dec_false fact22) (dec_false fact29) (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact32) (dec_true fact39) (dec_true fact40) (dec_false fact42) (dec_false fact43) (dec_false fact46) (dec_false fact47) (dec_false fact50) (dec_false fact51) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12300 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact69, fact41⟩, realises2⟩
-- 0000001000000110000000000000: sum(cantor-cube-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact73, fact78, fact79, fact80, fact84, fact89, fact92, fact96, fact98, fact101, fact102, fact104, fact106, fact108, fact109, fact110, fact112, fact113, fact115, fact117, fact118, fact121, fact122, fact124, fact125, fact127, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24640 : Nat).testBit i.val) :=
  Core.mk_realises 24640 (dec_false fact73) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact84) (dec_false fact89) (dec_true fact92) (dec_false fact96) (dec_false fact98) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_true fact108) (dec_true fact109) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact118) (dec_false fact121) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact131, fact132⟩, realises19⟩
-- 0011000000011100010000000000: sum(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(Finite ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact145, fact146, fact147, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (145420 : Nat).testBit i.val) :=
  Core.mk_realises 145420 (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145420 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact165, fact166⟩, realises24⟩
-- 0000001000000110000010000000: sum(cantor-cube-two-to-c, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  Core.mk_realises 1073216 (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact203, fact204⟩, realises50⟩
-- 0011000000011100010000010000: sum(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  Core.mk_realises 8534028 (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact233, fact234⟩, realises83⟩
-- 0000001000000110000000001000: sum(cantor-cube-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact263, fact264⟩, realises93⟩
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨fact72, fact77, fact75, fact70, fact83, fact88, fact91, fact95, fact97, fact100, fact99, fact103, fact105, fact107, fact74, fact82, fact111, fact81, fact114, fact116, fact85, fact120, fact119, fact123, fact90, fact126, fact128, fact266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false fact72) (dec_false fact77) (dec_false fact75) (dec_false fact70) (dec_false fact83) (dec_false fact88) (dec_true fact91) (dec_false fact95) (dec_false fact97) (dec_false fact100) (dec_false fact99) (dec_false fact103) (dec_false fact105) (dec_true fact107) (dec_true fact74) (dec_false fact82) (dec_false fact111) (dec_false fact81) (dec_false fact114) (dec_false fact116) (dec_true fact85) (dec_false fact120) (dec_false fact119) (dec_false fact123) (dec_true fact90) (dec_false fact126) (dec_false fact128) (dec_false fact266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact93, fact94⟩, realises95⟩
-- 0011111111111101111010011110: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (SequentialSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (SeqCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat (ℕ → Bool))) ∧ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(ExtremallyDisconnected (ℕ → Bool))) ∧ (¬(TopologyByExample.FSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) := ⟨Shared02.fact111, Shared02.fact94, Shared02.fact76, Shared02.fact131, Shared02.fact119, Shared02.fact97, Shared02.fact98, Shared03.fact223, Shared02.fact118, Shared02.fact123, Shared03.fact244, Shared02.fact121, Shared03.fact231, Shared02.fact114, Shared02.fact89, fact267, Shared02.fact120, Shared02.fact81, Shared03.fact243, Shared03.fact260, Shared03.fact266, Shared02.fact113, Shared02.fact115, Shared02.fact80, Shared02.fact104, Shared02.fact105, Shared03.fact238, Shared02.fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow (ℕ → Bool) = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  Core.mk_realises 127385596 (dec_false Shared02.fact111) (dec_false Shared02.fact94) (dec_true Shared02.fact76) (dec_true Shared02.fact131) (dec_true Shared02.fact119) (dec_true Shared02.fact97) (dec_true Shared02.fact98) (dec_true Shared03.fact223) (dec_true Shared02.fact118) (dec_true Shared02.fact123) (dec_true Shared03.fact244) (dec_true Shared02.fact121) (dec_true Shared03.fact231) (dec_true Shared02.fact114) (dec_false Shared02.fact89) (dec_true fact267) (dec_true Shared02.fact120) (dec_true Shared02.fact81) (dec_true Shared03.fact243) (dec_false Shared03.fact260) (dec_true Shared03.fact266) (dec_false Shared02.fact113) (dec_false Shared02.fact115) (dec_true Shared02.fact80) (dec_true Shared02.fact104) (dec_true Shared02.fact105) (dec_true Shared03.fact238) (dec_false Shared02.fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared03.fact211, Shared03.fact227⟩, realises127⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact277, fact278, fact279, fact276, fact280, fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact276) (dec_true fact280) (dec_true fact281) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact301, fact282⟩, realises132⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact303, fact305, fact4, fact11, fact15, fact19, fact21, fact28, fact63, fact34, fact31, fact144, fact38, fact307, fact150, fact14, fact45, fact149, fact49, fact312, fact56, fact315, fact317, fact30, fact61, fact65, fact64, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact303) (dec_false fact305) (dec_true fact4) (dec_true fact11) (dec_false fact15) (dec_false fact19) (dec_false fact21) (dec_false fact28) (dec_false fact63) (dec_false fact34) (dec_false fact31) (dec_true fact144) (dec_true fact38) (dec_true fact307) (dec_false fact150) (dec_false fact14) (dec_false fact45) (dec_true fact149) (dec_false fact49) (dec_false fact312) (dec_false fact56) (dec_false fact315) (dec_false fact317) (dec_true fact30) (dec_false fact61) (dec_false fact65) (dec_false fact64) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨fact6, fact10⟩, realises163⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨Shared03.fact81, Shared03.fact84, Shared03.fact72, Shared03.fact108, Shared03.fact69, Shared03.fact86, Shared03.fact87, Shared03.fact71, Shared03.fact99, Shared03.fact105, Shared03.fact90, Shared03.fact103, Shared03.fact106, Shared03.fact97, Shared03.fact78, Shared03.fact73, Shared03.fact100, Shared03.fact74, Shared03.fact89, Shared03.fact104, Shared03.fact109, Shared03.fact96, Shared03.fact98, Shared03.fact101, Shared03.fact92, Shared03.fact79, Shared03.fact80, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false Shared03.fact81) (dec_false Shared03.fact84) (dec_true Shared03.fact72) (dec_true Shared03.fact108) (dec_true Shared03.fact69) (dec_true Shared03.fact86) (dec_true Shared03.fact87) (dec_true Shared03.fact71) (dec_true Shared03.fact99) (dec_true Shared03.fact105) (dec_true Shared03.fact90) (dec_true Shared03.fact103) (dec_true Shared03.fact106) (dec_true Shared03.fact97) (dec_false Shared03.fact78) (dec_true Shared03.fact73) (dec_true Shared03.fact100) (dec_true Shared03.fact74) (dec_true Shared03.fact89) (dec_false Shared03.fact104) (dec_false Shared03.fact109) (dec_false Shared03.fact96) (dec_false Shared03.fact98) (dec_false Shared03.fact101) (dec_true Shared03.fact92) (dec_true Shared03.fact79) (dec_true Shared03.fact80) (dec_true fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared03.fact68, Shared03.fact70⟩, realises176⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
