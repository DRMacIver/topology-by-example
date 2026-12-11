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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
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
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LongOrderArcs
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → Bool) := by
  have h2 : Nonempty (ℕ → Bool) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (sp7) := by
  have h4 : Nonempty (sp7) := inferInstance
  exact h4
private theorem fact2 : ¬(Finite (sp3)) :=
  have _h3 : Nonempty (ℕ → Bool) := condition0
  have _h5 : Nonempty (sp7) := condition1
  propLogic83 _ _ _ Shared01.fact37 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact3 : ¬(Countable (sp3)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition0
  have _h9 : Nonempty (sp7) := condition1
  propLogic83 _ _ _ Shared01.fact19 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact4 : Cardinal.mk TopologyByExample.LongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.longRay
private theorem fact5 : Cardinal.mk TopologyByExample.LongRay ≤ Cardinal.continuum :=
  propLogic0 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LongRay)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic65 _ _ fact5 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.LongRay)))
private theorem fact7 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic47 _ _ _ Shared02.fact244 fact6 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact8 : CompactSpace (sp7) :=
  propLogic48 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
private theorem fact9 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact10 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h23 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h22 : T2Space TopologyByExample.LongRay := propLogic1 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact9 h23
    exact h22
private theorem fact11 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
private theorem fact12 : T2Space (sp7) :=
  propLogic66 _ _ _ fact10 fact11 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
private theorem fact13 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic10 _ _ _ _ fact8 fact12 fact6 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp7)) (h3 := h3))
private theorem fact14 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic47 _ _ _ Shared02.fact292 fact13 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact15 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
private theorem fact16 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic64 _ _ fact15 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp7)))
private theorem fact18 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h32 : Nonempty (ℕ → Bool) := condition0
  have _h33 : Nonempty (sp7) := condition1
  propLogic91 _ _ _ fact17 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact19 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
private theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact21 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic73 _ _ fact20 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
private theorem fact22 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h40 : Nonempty (ℕ → Bool) := condition0
  propLogic64 _ _ fact21 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact23 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic73 _ _ fact19 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact24 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h45 : Nonempty (ℕ → Bool) := condition0
  propLogic64 _ _ fact23 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact25 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
private theorem fact26 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact27 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact28 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
private theorem fact29 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic19 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact30 : ¬(FirstCountableTopology (sp7)) :=
  propLogic74 _ _ _ fact25 fact29 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact31 : ¬(FirstCountableTopology (sp3)) :=
  have _h56 : Nonempty (ℕ → Bool) := condition0
  propLogic64 _ _ fact30 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact32 : ¬(SequentialSpace (sp7)) := TopologyByExample.ClosedLongRay.not_sequentialSpace
private theorem fact33 : ¬(SequentialSpace (sp3)) :=
  have _h60 : Nonempty (ℕ → Bool) := condition0
  have _h61 : Nonempty (sp7) := condition1
  propLogic81 _ _ _ fact32 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact34 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp3)))
private theorem fact35 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact36 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := by
  have h66 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp7)) → (FirstCountableTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp7) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp7))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp7))
  have h65 : ¬(TopologyByExample.CountablyTightSpace (sp7)) := propLogic17 (TopologyByExample.CountablyTightSpace (sp7)) (FirstCountableTopology (sp7)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) fact35 fact30 h66
  exact h65
private theorem fact37 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h67 : Nonempty (ℕ → Bool) := condition0
  have _h68 : Nonempty (sp7) := condition1
  propLogic81 _ _ _ fact36 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact38 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic163 _ _ _ _ _ _ _ Shared03.fact235 fact36 Shared01.fact40 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact39 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
private theorem fact40 : SeqCompactSpace (sp7) :=
  propLogic78 _ _ fact39 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
private theorem fact41 : SeqCompactSpace (sp3) :=
  propLogic47 _ _ _ Shared03.fact278 fact40 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact42 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h77 : Nonempty (ℕ → Bool) := condition0
  have _h78 : Nonempty (sp7) := condition1
  propLogic122 _ _ _ Shared01.fact40 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact43 : T2Space (sp3) :=
  propLogic47 _ _ _ Shared03.fact243 fact12 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact43 fact41 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h85 : Nonempty (ℕ → Bool) := condition0
  propLogic64 _ _ fact16 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact46 : ¬(ParacompactSpace TopologyByExample.LongRay) :=
  propLogic19 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact47 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic64 _ _ fact46 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.LongRay)))
private theorem fact48 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h92 : Nonempty (ℕ → Bool) := condition0
  have _h93 : Nonempty (sp7) := condition1
  propLogic81 _ _ _ fact47 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact49 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic79 _ _ _ _ _ _ _ _ _ fact16 Shared03.fact235 Shared03.fact239 Shared03.fact241 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact51 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic73 _ _ fact50 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.LongRay)))
private theorem fact52 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h102 : Nonempty (ℕ → Bool) := condition0
  have _h103 : Nonempty (sp7) := condition1
  propLogic81 _ _ _ fact51 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact53 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h106 : Nonempty (ℕ → Bool) := condition0
  have _h107 : Nonempty (sp7) := condition1
  propLogic83 _ _ _ Shared03.fact272 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact54 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
private theorem fact55 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic64 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact59 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h118 : Nonempty (ℕ → Bool) := condition0
  have _h119 : Nonempty (sp7) := condition1
  propLogic91 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact60 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h122 : Nonempty (sp7) := condition1
  propLogic64 _ _ Shared01.fact39 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact61 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h125 : Nonempty (ℕ → Bool) := condition0
  have _h126 : Nonempty (sp7) := condition1
  propLogic164 _ _ _ Shared01.fact41 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h129 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h128 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact49 h129
  exact h128
private theorem fact63 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp7)))
private theorem fact64 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h133 : Nonempty (ℕ → Bool) := condition0
  have _h134 : Nonempty (sp7) := condition1
  propLogic91 _ _ _ fact63 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact65 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp7)))
private theorem fact66 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp7)))
private theorem fact67 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp7)))
private theorem fact68 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h143 : Nonempty (ℕ → Bool) := condition0
  have _h144 : Nonempty (sp7) := condition1
  propLogic91 _ _ _ fact67 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact69 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h147 : Nonempty (ℕ → Bool) := condition0
  have _h148 : Nonempty (sp7) := condition1
  propLogic91 _ _ _ fact66 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact70 : ¬(PreconnectedSpace (sp3)) :=
  have _h151 : Nonempty (ℕ → Bool) := condition0
  have _h152 : Nonempty (sp7) := condition1
  propLogic83 _ _ _ Shared01.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact71 : CompactSpace (sp3) :=
  propLogic47 _ _ _ Shared03.fact225 fact8 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact72 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
private theorem fact73 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact74 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact75 : ¬(Finite (sp1)) :=
  propLogic100 _ _ _ fact74 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact76 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
private theorem fact77 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic61 _ _ fact76 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact78 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space < Cardinal.continuum) :=
  propLogic3 _ _ fact77 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact79 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact80 : ¬(Countable (sp1)) :=
  propLogic100 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact81 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact82 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic100 _ _ _ fact72 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact83 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic61 _ _ fact76 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact84 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact83 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact86 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic100 _ _ _ fact85 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact87 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
private theorem fact88 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact89 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact90 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact89 fact72 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact91 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic100 _ _ _ fact90 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
private theorem fact93 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact94 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic102 _ _ _ fact93 Shared02.fact157 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact96 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact97 : ¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic22 _ _ _ _ fact95 fact96 fact77 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact98 : ¬(FirstCountableTopology (sp1)) :=
  propLogic100 _ _ _ fact97 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : ¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic70 _ _ _ _ _ fact95 fact96 fact93 fact77 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact100 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic100 _ _ _ fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic40 _ _ fact76 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact102 : ¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact103 : ¬(SequentialSpace (sp1)) :=
  propLogic100 _ _ _ fact102 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic100 _ _ _ fact101 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact105 : ¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic70 _ _ _ _ _ fact95 fact96 fact93 fact77 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h4 := h4))
private theorem fact106 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic100 _ _ _ fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : ¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic71 _ _ _ fact76 fact96 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact108 : ¬(SeqCompactSpace (sp1)) :=
  propLogic100 _ _ _ fact107 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact109 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic55 _ _ _ fact92 fact74 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic108 _ _ _ fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic108 _ _ _ fact76 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact112 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic100 _ _ _ fact84 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact113 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic8 _ _ _ fact96 fact83 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact114 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic100 _ _ _ fact113 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact115 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic100 _ _ _ fact83 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact117 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic100 _ _ _ fact116 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ _ fact95 fact107 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic100 _ _ _ fact118 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact120 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact185 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact121 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic13 _ _ fact109 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact122 : ¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic20 _ _ _ fact96 fact121 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact123 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic100 _ _ _ fact122 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact124 : ¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic23 _ _ _ _ fact88 fact96 fact109 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact125 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic100 _ _ _ fact124 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := by
  have h258 : (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CantorCubeTwoToC.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)
  have h257 : ¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) (∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder) fact83 h258
  exact h257
private theorem fact127 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ fact95 Shared02.fact146 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact128 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact164 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact129 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic5 _ _ _ fact93 fact85 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h2 := h2))
private theorem fact130 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic100 _ _ _ fact129 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact131 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact132 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic100 _ _ _ fact131 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h271 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.Helly.Space := by
  have h273 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h273
private theorem fact135 : ¬(PreconnectedSpace (sp1)) :=
  have _h272 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition133
  have _h274 : Nonempty TopologyByExample.Helly.Space := condition134
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact136 : CompactSpace (sp1) :=
  propLogic102 _ _ _ fact95 Shared02.fact146 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact137 : T2Space (sp1) :=
  propLogic102 _ _ _ fact96 Shared02.fact166 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact138 : ¬(Finite (sp6)) :=
  propLogic100 _ _ _ Shared03.fact333 («conditional_rule.sum-finite» (X := (Circle)) (Y := (sp7)))
private theorem fact139 : ¬(Countable (sp6)) :=
  propLogic100 _ _ _ Shared01.fact74 («conditional_rule.sum-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact140 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic102 _ _ _ Shared03.fact304 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact141 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic102 _ _ _ Shared03.fact346 fact13 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (sp7)))
private theorem fact142 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic98 _ _ _ fact17 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact143 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic98 _ _ _ fact21 («conditional_rule.sum-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact144 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ fact23 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (sp7)))
private theorem fact145 : ¬(FirstCountableTopology (sp6)) :=
  propLogic98 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact146 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic98 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (sp7)))
private theorem fact147 : ¬(SequentialSpace (sp6)) :=
  propLogic98 _ _ _ fact32 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (sp7)))
private theorem fact148 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic98 _ _ _ fact36 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : TopologyByExample.RadialSpace (sp7) := by
  first
  | infer_instance
  |
    have h304 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp7)) := by
      clear * -
      let X : Type _ := sp7
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp7))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp7))
    have h303 : TopologyByExample.RadialSpace (sp7) := propLogic1 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (TopologyByExample.RadialSpace (sp7)) fact35 h304
    exact h303
private theorem fact150 : TopologyByExample.RadialSpace (sp6) :=
  propLogic102 _ _ _ Shared01.fact94 fact149 («conditional_rule.sum-radial» (X := (Circle)) (Y := (sp7)))
private theorem fact151 : SeqCompactSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact341 fact40 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact152 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic108 _ _ _ Shared03.fact334 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h314 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h313 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact9 h314
    exact h313
private theorem fact154 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LongRay) :=
  propLogic13 _ _ fact153 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LongRay)))
private theorem fact155 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic64 _ _ fact154 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.LongRay)))
private theorem fact156 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic105 _ _ _ Shared01.fact68 fact155 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (sp7)))
private theorem fact157 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic98 _ _ _ fact16 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact158 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic98 _ _ _ fact47 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (sp7)))
private theorem fact159 : CompletelyNormalSpace (sp7) :=
  propLogic76 _ _ _ _ fact153 fact10 fact11 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
private theorem fact160 : CompletelyNormalSpace (sp6) :=
  propLogic102 _ _ _ Shared01.fact64 fact159 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact161 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic98 _ _ _ fact51 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (sp7)))
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic100 _ _ _ Shared01.fact95 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact163 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact164 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic100 _ _ _ Shared03.fact328 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (sp7)))
private theorem fact165 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic100 _ _ _ Shared03.fact335 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (sp7)))
private theorem fact166 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared03.fact300 fact8 Shared03.fact318 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic98 _ _ _ fact63 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic98 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic98 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty Circle := by
  have h345 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h345
private theorem fact171 : ¬(PreconnectedSpace (sp6)) :=
  have _h346 : Nonempty Circle := condition170
  have _h347 : Nonempty (sp7) := condition1
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (sp7)))
private theorem fact172 : CompactSpace (sp6) :=
  propLogic102 _ _ _ Shared03.fact300 fact8 («conditional_rule.sum-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact173 : T2Space (sp6) :=
  propLogic102 _ _ _ Shared03.fact302 fact12 («conditional_rule.sum-t2» (X := (Circle)) (Y := (sp7)))
private theorem fact174 : ¬(Finite (sp0)) :=
  propLogic100 _ _ _ fact74 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact175 : ¬(Countable (sp0)) :=
  propLogic100 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact176 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact177 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic100 _ _ _ fact72 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic100 _ _ _ fact85 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact179 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic100 _ _ _ fact90 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact180 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic102 _ _ _ fact93 Shared00.fact120 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact181 : ¬(FirstCountableTopology (sp0)) :=
  propLogic100 _ _ _ fact97 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact182 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic100 _ _ _ fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact183 : ¬(SequentialSpace (sp0)) :=
  propLogic100 _ _ _ fact102 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact184 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic100 _ _ _ fact101 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact185 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic100 _ _ _ fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact186 : ¬(SeqCompactSpace (sp0)) :=
  propLogic100 _ _ _ fact107 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact187 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic108 _ _ _ fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact188 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic108 _ _ _ fact76 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact189 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic100 _ _ _ fact84 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact190 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic100 _ _ _ fact113 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact191 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic100 _ _ _ fact83 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact192 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic100 _ _ _ fact116 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact193 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic100 _ _ _ fact118 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact194 : ZeroDimensionalSpace (sp0) :=
  propLogic102 _ _ _ fact87 Shared00.fact151 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact195 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic100 _ _ _ fact122 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact196 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic100 _ _ _ fact124 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact197 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ fact95 Shared00.fact111 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact198 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic98 _ _ _ Shared00.fact127 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact199 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic100 _ _ _ fact129 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact200 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic100 _ _ _ fact131 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact201 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact202 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact203 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic112 _ _ _ fact87 fact202 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact204 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact205 : TotallyDisconnectedSpace (sp0) :=
  propLogic102 _ _ _ fact204 Shared00.fact141 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact206 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic11 _ _ _ fact93 fact73 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
private theorem fact207 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact208 : ¬(DiscreteTopology (sp0)) :=
  propLogic100 _ _ _ fact207 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact209 : ¬(PreconnectedSpace (sp0)) :=
  propLogic20 _ _ _ fact205 fact208 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp0)))
private theorem fact210 : CompactSpace (sp0) :=
  propLogic102 _ _ _ fact95 Shared00.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact211 : T2Space (sp0) :=
  propLogic102 _ _ _ fact96 Shared00.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (TopologyByExample.DoubleArrow)))
private theorem fact212 : ¬(Finite (sp4)) :=
  propLogic83 _ _ _ Shared01.fact37 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact213 : ¬(Countable (sp4)) :=
  propLogic83 _ _ _ Shared01.fact19 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact214 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic121 _ _ _ Shared02.fact244 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact215 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic121 _ _ _ Shared02.fact292 fact13 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact216 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ fact17 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact217 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic91 _ _ _ fact21 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact218 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ fact23 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact219 : ¬(FirstCountableTopology (sp4)) :=
  propLogic91 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact220 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic91 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact221 : ¬(SequentialSpace (sp4)) :=
  propLogic91 _ _ _ fact32 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact222 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic91 _ _ _ fact36 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact223 : TopologyByExample.RadialSpace (sp4) :=
  propLogic121 _ _ _ Shared01.fact47 fact149 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact224 : SeqCompactSpace (sp4) :=
  propLogic121 _ _ _ Shared03.fact278 fact40 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact225 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic122 _ _ _ Shared01.fact40 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact226 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic123 _ _ _ Shared01.fact14 fact155 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact227 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic91 _ _ _ fact16 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact228 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic91 _ _ _ fact47 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact229 : CompletelyNormalSpace (sp4) :=
  propLogic121 _ _ _ Shared01.fact6 fact159 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact230 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic91 _ _ _ fact51 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact272 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic91 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact233 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic83 _ _ _ Shared01.fact39 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact234 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic83 _ _ _ Shared01.fact41 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h476 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp7
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp7)) → (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)))
    have h475 : ∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder := propLogic157 (CompactSpace (sp7)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact225 fact8 Shared01.fact5 fact35 h476
    exact h475
private theorem fact236 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic91 _ _ _ fact63 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact237 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic91 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact238 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic91 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact239 : ¬(PreconnectedSpace (sp4)) :=
  have _h484 : Nonempty (ℕ → Bool) := condition0
  have _h485 : Nonempty (sp7) := condition1
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact240 : CompactSpace (sp4) :=
  propLogic121 _ _ _ Shared03.fact225 fact8 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact241 : T2Space (sp4) :=
  propLogic121 _ _ _ Shared03.fact243 fact12 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp7)))
private theorem fact242 : ¬(Finite (sp2)) :=
  propLogic83 _ _ _ fact74 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact243 : ¬(Countable (sp2)) :=
  propLogic83 _ _ _ fact79 («conditional_rule.sum-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact244 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic83 _ _ _ fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact245 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic83 _ _ _ fact72 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic83 _ _ _ fact85 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact247 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic83 _ _ _ fact90 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact248 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic121 _ _ _ fact93 Shared03.fact313 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact249 : ¬(FirstCountableTopology (sp2)) :=
  propLogic83 _ _ _ fact97 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact250 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic83 _ _ _ fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact251 : ¬(SequentialSpace (sp2)) :=
  propLogic83 _ _ _ fact102 («conditional_rule.sum-sequential» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact252 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic83 _ _ _ fact101 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact253 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic83 _ _ _ fact105 («conditional_rule.sum-radial» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact254 : ¬(SeqCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact107 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact255 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic122 _ _ _ fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact256 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic122 _ _ _ fact76 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact257 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic83 _ _ _ fact84 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact258 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic83 _ _ _ fact113 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact259 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic83 _ _ _ fact83 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact260 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic83 _ _ _ fact116 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact261 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic83 _ _ _ fact118 («conditional_rule.sum-scattered» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact263 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic83 _ _ _ fact122 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact264 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic83 _ _ _ fact124 («conditional_rule.sum-f-space» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact265 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact95 Shared03.fact306 fact126 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact266 : TopologyByExample.DyadicSpace (sp2) :=
  propLogic121 _ _ _ fact92 Shared03.fact323 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact267 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact129 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact268 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic83 _ _ _ fact131 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty (Circle × Circle) := by
  have h548 : Nonempty Circle := condition170
  let : Nonempty Circle := h548
  have h549 : Nonempty Circle := condition170
  let : Nonempty Circle := h549
  have h547 : Nonempty (Circle × Circle) := inferInstance
  exact h547
private theorem fact270 : ¬(PreconnectedSpace (sp2)) :=
  have _h546 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition133
  have _h550 : Nonempty (Circle × Circle) := condition269
  propLogic107 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact271 : CompactSpace (sp2) :=
  propLogic121 _ _ _ fact95 Shared03.fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact272 : T2Space (sp2) :=
  propLogic121 _ _ _ fact96 Shared03.fact345 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × Circle)))
private theorem fact273 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact274 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic20 _ _ _ fact87 fact273 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact275 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared01.fact45 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
private theorem fact276 : ¬(Finite (sp5)) :=
  have _h563 : Nonempty Circle := condition170
  have _h564 : Nonempty (sp7) := condition1
  propLogic100 _ _ _ Shared03.fact333 («conditional_rule.product-finite» (X := (Circle)) (Y := (sp7)))
private theorem fact277 : ¬(Countable (sp5)) :=
  have _h567 : Nonempty Circle := condition170
  have _h568 : Nonempty (sp7) := condition1
  propLogic100 _ _ _ Shared01.fact74 («conditional_rule.product-countable» (X := (Circle)) (Y := (sp7)))
private theorem fact278 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic31 _ _ _ Shared03.fact304 fact6 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (sp7)) (h1 := h1) (h2 := h2))
private theorem fact279 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic31 _ _ _ Shared03.fact346 fact13 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact280 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h575 : Nonempty Circle := condition170
  have _h576 : Nonempty (sp7) := condition1
  propLogic98 _ _ _ fact17 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (sp7)))
private theorem fact281 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h579 : Nonempty Circle := condition170
  propLogic64 _ _ fact21 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact282 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h582 : Nonempty Circle := condition170
  propLogic64 _ _ fact23 («conditional_rule.product-countable-chain-condition-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact283 : ¬(FirstCountableTopology (sp5)) :=
  have _h585 : Nonempty Circle := condition170
  propLogic64 _ _ fact30 («conditional_rule.product-first-countable-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact284 : ¬(SequentialSpace (sp5)) :=
  have _h589 : Nonempty Circle := condition170
  have _h590 : Nonempty (sp7) := condition1
  propLogic99 _ _ _ fact32 («conditional_rule.product-sequential-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact285 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp5)))
private theorem fact286 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h594 : Nonempty Circle := condition170
  have _h595 : Nonempty (sp7) := condition1
  propLogic99 _ _ _ fact36 («conditional_rule.product-countable-tightness-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact287 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic165 _ _ _ _ _ _ _ Shared03.fact343 fact36 Shared03.fact334 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact288 : SeqCompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact341 fact40 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact289 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h602 : Nonempty Circle := condition170
  have _h603 : Nonempty (sp7) := condition1
  propLogic108 _ _ _ Shared03.fact334 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (sp7)))
private theorem fact290 : T2Space (sp5) :=
  propLogic31 _ _ _ Shared03.fact302 fact12 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact291 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic2 _ _ _ fact290 fact288 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact292 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h610 : Nonempty Circle := condition170
  propLogic64 _ _ fact16 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact293 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h613 : Nonempty Circle := condition170
  have _h614 : Nonempty (sp7) := condition1
  propLogic99 _ _ _ fact47 («conditional_rule.product-hereditarily-paracompact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact294 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic162 _ _ _ _ _ _ _ _ _ fact16 Shared03.fact343 Shared03.fact303 Shared03.fact319 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (sp7)))
private theorem fact295 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h619 : Nonempty Circle := condition170
  have _h620 : Nonempty (sp7) := condition1
  propLogic99 _ _ _ fact51 («conditional_rule.product-hereditarily-separable-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h623 : Nonempty Circle := condition170
  have _h624 : Nonempty (sp7) := condition1
  propLogic100 _ _ _ Shared01.fact95 («conditional_rule.product-scattered» (X := (Circle)) (Y := (sp7)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h627 : Nonempty Circle := condition170
  have _h628 : Nonempty (sp7) := condition1
  propLogic100 _ _ _ Shared03.fact348 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (sp7)))
private theorem fact298 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h631 : Nonempty (sp7) := condition1
  propLogic64 _ _ Shared03.fact328 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (sp7)))
private theorem fact299 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h634 : Nonempty Circle := condition170
  have _h635 : Nonempty (sp7) := condition1
  propLogic109 _ _ _ Shared03.fact335 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact300 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h638 : Nonempty Circle := condition170
  have _h639 : Nonempty (sp7) := condition1
  propLogic110 _ _ _ _ _ Shared03.fact300 Shared03.fact318 («conditional_rule.product-linearly-orderable-compact-factors» (X := (Circle)) (Y := (sp7)))
private theorem fact301 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h642 : Nonempty Circle := condition170
  have _h643 : Nonempty (sp7) := condition1
  propLogic98 _ _ _ fact63 («conditional_rule.product-dyadic» (X := (Circle)) (Y := (sp7)))
private theorem fact302 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h646 : Nonempty Circle := condition170
  have _h647 : Nonempty (sp7) := condition1
  propLogic98 _ _ _ fact67 («conditional_rule.product-eberlein-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact303 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h650 : Nonempty Circle := condition170
  have _h651 : Nonempty (sp7) := condition1
  propLogic98 _ _ _ fact66 («conditional_rule.product-corson-compact» (X := (Circle)) (Y := (sp7)))
private theorem fact304 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
private theorem fact305 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
private theorem fact306 : PreconnectedSpace Circle :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
private theorem fact307 : PreconnectedSpace (sp7) :=
  propLogic166 _ _ _ fact28 fact55 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
private theorem fact308 : PreconnectedSpace (sp5) :=
  propLogic31 _ _ _ fact306 fact307 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact309 : CompactSpace (sp5) :=
  propLogic31 _ _ _ Shared03.fact300 fact8 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (sp7)))
private theorem fact310 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
private theorem fact311 : ¬(Finite (sp7)) :=
  propLogic73 _ _ fact310 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.LongRay)))
private theorem fact312 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
private theorem fact313 : ¬(Countable (sp7)) :=
  propLogic73 _ _ fact312 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.LongRay)))
private theorem fact314 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact26 fact310 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)) (h2 := h2))
private theorem fact315 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LongRay)))
private theorem fact316 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
private theorem fact317 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
private theorem fact318 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
private theorem fact319 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic33 _ _ _ fact316 fact318 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
private theorem fact320 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic73 _ _ fact319 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
private theorem fact321 : ¬(PreirreducibleSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
private theorem fact322 : ¬(ExtremallyDisconnected TopologyByExample.LongRay) :=
  propLogic5 _ _ _ fact55 fact321 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LongRay)))
private theorem fact323 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic64 _ _ fact322 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.LongRay)))
private theorem fact324 : CompletelyRegularSpace (sp7) :=
  propLogic77 _ _ _ _ fact10 fact11 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
private theorem fact325 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic23 _ _ _ _ fact324 fact12 fact315 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp7)))
-- 0011000000001100000000000000: product(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)))) := ⟨fact2, fact3, fact7, fact14, fact18, fact22, fact24, fact31, fact34, fact33, fact37, fact38, fact41, fact42, fact44, fact45, fact48, fact49, fact52, fact53, fact59, fact60, fact61, fact62, fact64, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (12300 : Nat).testBit i.val) :=
  Core.mk_realises 12300 (dec_false fact2) (dec_false fact3) (dec_true fact7) (dec_true fact14) (dec_false fact18) (dec_false fact22) (dec_false fact24) (dec_false fact31) (dec_false fact34) (dec_false fact33) (dec_false fact37) (dec_false fact38) (dec_true fact41) (dec_true fact42) (dec_false fact44) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact52) (dec_false fact53) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact64) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12300 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact71, fact43⟩, realises2⟩
-- 0000001000000110000000000000: sum(cantor-cube-two-to-c, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact75, fact80, fact81, fact82, fact86, fact91, fact94, fact98, fact100, fact103, fact104, fact106, fact108, fact110, fact111, fact112, fact114, fact115, fact117, fact119, fact120, fact123, fact125, fact127, fact128, fact130, fact132, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24640 : Nat).testBit i.val) :=
  Core.mk_realises 24640 (dec_false fact75) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact86) (dec_false fact91) (dec_true fact94) (dec_false fact98) (dec_false fact100) (dec_false fact103) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact120) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact136, fact137⟩, realises19⟩
-- 0011000000011100010000000000: sum(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(Finite ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact150, fact151, fact152, fact156, fact157, fact158, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((Circle) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (145420 : Nat).testBit i.val) :=
  Core.mk_realises 145420 (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact150) (dec_true fact151) (dec_true fact152) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145420 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact172, fact173⟩, realises24⟩
-- 0000001000000110000010000000: sum(cantor-cube-two-to-c, double-arrow)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)))) := ⟨fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)) = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  Core.mk_realises 1073216 (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (TopologyByExample.DoubleArrow)), inferInstance, ⟨fact210, fact211⟩, realises50⟩
-- 0011000000011100010000010000: sum(cantor-set, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  Core.mk_realises 8534028 (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534028 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact240, fact241⟩, realises83⟩
-- 0000001000000110000000001000: sum(cantor-cube-two-to-c, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (∀ S : Set (Set ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)))) := ⟨fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)) = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  Core.mk_realises 16801856 (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact271, fact272⟩, realises93⟩
-- 0000001000000110000010001000: cantor-cube-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(Finite TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Countable TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeTwoToC.Space) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CantorCubeTwoToC.Space, @OrderTopology TopologyByExample.CantorCubeTwoToC.Space _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CantorCubeTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space)) := ⟨fact74, fact79, fact77, fact72, fact85, fact90, fact93, fact97, fact99, fact102, fact101, fact105, fact107, fact109, fact76, fact84, fact113, fact83, fact116, fact118, fact87, fact122, fact124, fact126, fact92, fact129, fact131, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.CantorCubeTwoToC.Space) = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  Core.mk_realises 17850432 (dec_false fact74) (dec_false fact79) (dec_false fact77) (dec_false fact72) (dec_false fact85) (dec_false fact90) (dec_true fact93) (dec_false fact97) (dec_false fact99) (dec_false fact102) (dec_false fact101) (dec_false fact105) (dec_false fact107) (dec_true fact109) (dec_true fact76) (dec_false fact84) (dec_false fact113) (dec_false fact83) (dec_false fact116) (dec_false fact118) (dec_true fact87) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_true fact92) (dec_false fact129) (dec_false fact131) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17850432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorCubeTwoToC.Space), inferInstance, ⟨fact95, fact96⟩, realises95⟩
-- 0011111111111101111010011110: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(Finite (ℕ → Bool))) ∧ (¬(Countable (ℕ → Bool))) ∧ (Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (ℕ → Bool)) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (TopologicalSpace.SeparableSpace (ℕ → Bool)) ∧ (∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (ℕ → Bool)) ∧ (FrechetUrysohnSpace (ℕ → Bool)) ∧ (SequentialSpace (ℕ → Bool)) ∧ (TopologyByExample.CountablyTightSpace (ℕ → Bool)) ∧ (TopologyByExample.RadialSpace (ℕ → Bool)) ∧ (SeqCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool)) ∧ (¬(TopologyByExample.ContainsBetaNat (ℕ → Bool))) ∧ (PerfectlyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool)) ∧ (CompletelyNormalSpace (ℕ → Bool)) ∧ (TopologyByExample.HereditarilySeparableSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.ScatteredSpace (ℕ → Bool))) ∧ (ZeroDimensionalSpace (ℕ → Bool)) ∧ (¬(ExtremallyDisconnected (ℕ → Bool))) ∧ (¬(TopologyByExample.FSpace (ℕ → Bool))) ∧ (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (ℕ → Bool)) ∧ (TopologyByExample.EberleinCompactSpace (ℕ → Bool)) ∧ (TopologyByExample.CorsonCompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) := ⟨Shared01.fact37, Shared01.fact19, Shared02.fact244, Shared02.fact292, Shared01.fact45, Shared01.fact23, Shared01.fact24, Shared03.fact239, Shared01.fact44, Shared01.fact49, Shared03.fact246, Shared01.fact47, Shared03.fact278, Shared01.fact40, Shared01.fact14, fact275, Shared01.fact46, Shared01.fact6, Shared03.fact245, Shared03.fact272, Shared03.fact282, Shared01.fact39, Shared01.fact41, Shared01.fact5, Shared01.fact30, Shared01.fact31, Shared03.fact254, Shared01.fact13⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow (ℕ → Bool) = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  Core.mk_realises 127385596 (dec_false Shared01.fact37) (dec_false Shared01.fact19) (dec_true Shared02.fact244) (dec_true Shared02.fact292) (dec_true Shared01.fact45) (dec_true Shared01.fact23) (dec_true Shared01.fact24) (dec_true Shared03.fact239) (dec_true Shared01.fact44) (dec_true Shared01.fact49) (dec_true Shared03.fact246) (dec_true Shared01.fact47) (dec_true Shared03.fact278) (dec_true Shared01.fact40) (dec_false Shared01.fact14) (dec_true fact275) (dec_true Shared01.fact46) (dec_true Shared01.fact6) (dec_true Shared03.fact245) (dec_false Shared03.fact272) (dec_true Shared03.fact282) (dec_false Shared01.fact39) (dec_false Shared01.fact41) (dec_true Shared01.fact5) (dec_true Shared01.fact30) (dec_true Shared01.fact31) (dec_true Shared03.fact254) (dec_false Shared01.fact13)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127385596 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, ⟨Shared03.fact225, Shared03.fact243⟩, realises127⟩
-- 0011000000001100000000000001: product(circle, closed-long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(Finite ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(Countable ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (Cardinal.mk ((Circle) × (OnePoint TopologyByExample.LongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∀ S : Set (Set ((Circle) × (OnePoint TopologyByExample.LongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(FrechetUrysohnSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(SequentialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (SeqCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) × (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(PerfectlyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(CompletelyNormalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(ExtremallyDisconnected ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.FSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(∃ o : LinearOrder ((Circle) × (OnePoint TopologyByExample.LongRay)), @OrderTopology ((Circle) × (OnePoint TopologyByExample.LongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) × (OnePoint TopologyByExample.LongRay)))) ∧ (PreconnectedSpace ((Circle) × (OnePoint TopologyByExample.LongRay))) := ⟨fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact285, fact284, fact286, fact287, fact288, fact289, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow ((Circle) × (OnePoint TopologyByExample.LongRay)) = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  Core.mk_realises 134230028 (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact285) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230028 : Nat).testBit i.val) :=
  ⟨((Circle) × (OnePoint TopologyByExample.LongRay)), inferInstance, ⟨fact309, fact290⟩, realises132⟩
-- 0011000000011100010000010001: closed-long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(Finite (OnePoint TopologyByExample.LongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.LongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.LongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.LongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.LongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.LongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.LongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.LongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.LongRay))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.LongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) := ⟨fact311, fact313, fact6, fact13, fact17, fact21, fact23, fact30, fact65, fact32, fact36, fact149, fact40, fact315, fact155, fact16, fact47, fact159, fact51, fact320, fact58, fact323, fact325, fact35, fact63, fact67, fact66, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (OnePoint TopologyByExample.LongRay) = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  Core.mk_realises 142751756 (dec_false fact311) (dec_false fact313) (dec_true fact6) (dec_true fact13) (dec_false fact17) (dec_false fact21) (dec_false fact23) (dec_false fact30) (dec_false fact65) (dec_false fact32) (dec_false fact36) (dec_true fact149) (dec_true fact40) (dec_true fact315) (dec_false fact155) (dec_false fact16) (dec_false fact47) (dec_true fact159) (dec_false fact51) (dec_false fact320) (dec_false fact58) (dec_false fact323) (dec_false fact325) (dec_true fact35) (dec_false fact63) (dec_false fact67) (dec_false fact66) (dec_true fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751756 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.LongRay), inferInstance, ⟨fact8, fact12⟩, realises163⟩
-- 0011111111111101111000001111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (Cardinal.mk Circle ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (TopologicalSpace.SeparableSpace Circle) ∧ (∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology Circle) ∧ (FrechetUrysohnSpace Circle) ∧ (SequentialSpace Circle) ∧ (TopologyByExample.CountablyTightSpace Circle) ∧ (TopologyByExample.RadialSpace Circle) ∧ (SeqCompactSpace Circle) ∧ (TopologyByExample.HasNontrivialConvergentSequence Circle) ∧ (¬(TopologyByExample.ContainsBetaNat Circle)) ∧ (PerfectlyNormalSpace Circle) ∧ (TopologyByExample.HereditarilyParacompactSpace Circle) ∧ (CompletelyNormalSpace Circle) ∧ (TopologyByExample.HereditarilySeparableSpace Circle) ∧ (¬(TopologyByExample.ScatteredSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(ExtremallyDisconnected Circle)) ∧ (¬(TopologyByExample.FSpace Circle)) ∧ (¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace Circle) ∧ (TopologyByExample.EberleinCompactSpace Circle) ∧ (TopologyByExample.CorsonCompactSpace Circle) ∧ (PreconnectedSpace Circle) := ⟨Shared03.fact333, Shared01.fact74, Shared03.fact304, Shared03.fact346, Shared03.fact301, Shared03.fact311, Shared01.fact77, Shared03.fact303, Shared03.fact314, Shared03.fact315, Shared03.fact316, Shared01.fact94, Shared03.fact341, Shared03.fact334, Shared01.fact68, Shared01.fact63, Shared01.fact90, Shared01.fact64, Shared01.fact92, Shared01.fact95, Shared03.fact348, Shared03.fact328, Shared03.fact335, Shared03.fact318, Shared03.fact322, Shared03.fact307, Shared03.fact308, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (Circle) = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  Core.mk_realises 252166140 (dec_false Shared03.fact333) (dec_false Shared01.fact74) (dec_true Shared03.fact304) (dec_true Shared03.fact346) (dec_true Shared03.fact301) (dec_true Shared03.fact311) (dec_true Shared01.fact77) (dec_true Shared03.fact303) (dec_true Shared03.fact314) (dec_true Shared03.fact315) (dec_true Shared03.fact316) (dec_true Shared01.fact94) (dec_true Shared03.fact341) (dec_true Shared03.fact334) (dec_false Shared01.fact68) (dec_true Shared01.fact63) (dec_true Shared01.fact90) (dec_true Shared01.fact64) (dec_true Shared01.fact92) (dec_false Shared01.fact95) (dec_false Shared03.fact348) (dec_false Shared03.fact328) (dec_false Shared03.fact335) (dec_false Shared03.fact318) (dec_true Shared03.fact322) (dec_true Shared03.fact307) (dec_true Shared03.fact308) (dec_true fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (252166140 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, ⟨Shared03.fact300, Shared03.fact302⟩, realises176⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
