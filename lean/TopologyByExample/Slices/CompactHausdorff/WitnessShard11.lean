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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))
private noncomputable abbrev sp1 := TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev sp2 := TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp3 := TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)
private noncomputable abbrev sp4 := (TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp6 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp7 := (TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp8 := OnePoint TopologyByExample.OpenLongRay
private theorem fact0 : ¬(SecondCountableTopology (sp4)) :=
  have _h3 : Nonempty (sp8) := inferInstance
  propLogic70 _ _ Shared00.fact100 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact1 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact2 : ¬(Countable (sp4)) :=
  have _h7 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h8 : Nonempty (sp8) := inferInstance
  propLogic82 _ _ _ Shared00.fact107 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact3 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h11 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h12 : Nonempty (sp8) := inferInstance
  propLogic82 _ _ _ Shared00.fact93 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h15 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h16 : Nonempty (sp8) := inferInstance
  propLogic82 _ _ _ Shared00.fact92 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h19 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h20 : Nonempty (sp8) := inferInstance
  propLogic82 _ _ _ Shared00.fact122 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h23 : Nonempty (sp8) := inferInstance
  propLogic70 _ _ Shared00.fact106 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact7 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h26 : Nonempty (sp8) := inferInstance
  propLogic70 _ _ Shared00.fact109 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact8 : ¬(FirstCountableTopology (sp4)) :=
  have _h29 : Nonempty (sp8) := inferInstance
  propLogic70 _ _ Shared00.fact119 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact9 : ¬(TopologyByExample.CountablyTightSpace (sp8)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
private theorem fact10 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic146 _ _ _ _ _ _ _ Shared00.fact124 fact9 Shared00.fact117 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact12 : ¬(SequentialSpace (sp8)) := TopologyByExample.LongCircle.not_sequentialSpace
private theorem fact13 : ¬(SequentialSpace (sp4)) :=
  have _h36 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h37 : Nonempty (sp8) := inferInstance
  propLogic147 _ _ _ fact12 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h40 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h41 : Nonempty (sp8) := inferInstance
  propLogic147 _ _ _ fact9 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact15 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact16 : SeqCompactSpace (sp8) :=
  propLogic88 _ _ fact15 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact17 : SeqCompactSpace (sp4) :=
  propLogic145 _ _ _ Shared00.fact108 fact16 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact18 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h48 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h49 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared00.fact117 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact19 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact20 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h55 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h54 : T2Space TopologyByExample.OpenLongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact19 h55
    exact h54
private theorem fact21 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact22 : T2Space (sp8) :=
  propLogic85 _ _ _ fact20 fact21 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact23 : T2Space (sp4) :=
  propLogic145 _ _ _ Shared00.fact91 fact22 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact24 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic37 _ _ _ fact23 fact17 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact25 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h60 : Nonempty (sp8) := inferInstance
  propLogic70 _ _ Shared00.fact123 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact26 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact27 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic70 _ _ fact26 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h65 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h66 : Nonempty (sp8) := inferInstance
  propLogic147 _ _ _ fact27 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact29 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact30 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic70 _ _ fact29 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact31 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic184 _ _ _ _ _ _ _ _ _ Shared00.fact90 Shared00.fact124 Shared00.fact114 fact30 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact32 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h73 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h74 : Nonempty (sp8) := inferInstance
  propLogic148 _ _ _ Shared00.fact120 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact33 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
private theorem fact34 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem fact35 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem fact36 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic18 _ _ _ fact33 fact35 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact37 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic142 _ _ fact36 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
private theorem fact38 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h83 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h84 : Nonempty (sp8) := inferInstance
  propLogic87 _ _ _ fact37 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact40 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic70 _ _ fact42 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h95 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h96 : Nonempty (sp8) := inferInstance
  propLogic87 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact45 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h99 : Nonempty (sp8) := inferInstance
  propLogic70 _ _ Shared00.fact116 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact46 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h102 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h103 : Nonempty (sp8) := inferInstance
  propLogic148 _ _ _ Shared00.fact118 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact47 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h106 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h107 : Nonempty (sp8) := inferInstance
  propLogic165 _ _ _ _ _ Shared00.fact90 Shared00.fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact48 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h110 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h111 : Nonempty (sp8) := inferInstance
  propLogic82 _ _ _ Shared00.fact113 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact49 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp8)))
private theorem fact50 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact51 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp8)))
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h120 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h121 : Nonempty (sp8) := inferInstance
  propLogic87 _ _ _ fact51 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact53 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h124 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h125 : Nonempty (sp8) := inferInstance
  propLogic87 _ _ _ fact50 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact54 : ¬(PreconnectedSpace (sp4)) :=
  have _h128 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h129 : Nonempty (sp8) := inferInstance
  propLogic82 _ _ _ Shared00.fact102 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact55 : CompactSpace (sp8) :=
  propLogic84 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact56 : CompactSpace (sp4) :=
  propLogic145 _ _ _ Shared00.fact90 fact55 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact57 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : T1Space (sp8) :=
  propLogic139 _ _ fact57 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : TopologyByExample.HasClosedPoint (sp8) :=
  have _h142 : Nonempty (sp8) := inferInstance
  propLogic6 _ _ fact58 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (sp8)))
private theorem fact60 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic84 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact61 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact62 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(SecondCountableTopology (sp8)) :=
  propLogic70 _ _ fact63 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(SecondCountableTopology (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact64 («conditional_rule.wedge-second-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact66 : ¬(Finite (sp1)) :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact67 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic142 _ _ fact62 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact67 («conditional_rule.wedge-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact69 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact68 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact70 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic107 _ _ Shared00.fact93 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic104 _ _ _ _ _ fact59 fact60 fact70 («conditional_rule.wedge-cardinality-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact72 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic107 _ _ Shared00.fact92 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact73 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic185 _ _ _ _ _ fact59 fact60 fact72 («conditional_rule.wedge-weight-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact74 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic5 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact74 («conditional_rule.wedge-metrizable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact76 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic142 _ _ fact61 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact77 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic100 _ _ _ _ _ fact59 fact60 fact76 («conditional_rule.wedge-countable-chain-condition» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact78 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact79 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact78 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact80 : ¬(FirstCountableTopology (sp8)) :=
  propLogic86 _ _ _ fact57 fact79 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(FirstCountableTopology (sp1)) :=
  propLogic100 _ _ _ _ _ fact59 fact60 fact80 («conditional_rule.wedge-first-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact82 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact59 fact60 fact49 («conditional_rule.wedge-frechet-urysohn» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact83 : ¬(SequentialSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact12 («conditional_rule.wedge-sequential» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact84 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact59 fact60 fact9 («conditional_rule.wedge-countable-tightness» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact85 : TopologyByExample.RadialSpace (sp8) := TopologyByExample.CompactHausdorff.longCircle_radial
private theorem fact86 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic105 _ _ Shared00.fact89 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact86 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact88 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact89 : TopologyByExample.RadialSpace (sp1) :=
  propLogic99 _ _ _ _ _ fact59 fact60 fact85 fact88 («conditional_rule.wedge-radial» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact90 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic105 _ _ Shared00.fact108 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : SeqCompactSpace (sp1) :=
  propLogic99 _ _ _ _ _ fact59 fact60 fact16 fact90 («conditional_rule.wedge-sequentially-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact92 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
private theorem fact93 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ _ fact92 fact35 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact94 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic34 _ _ _ fact57 fact93 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem fact95 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic101 _ _ _ _ _ fact59 fact60 fact95 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h214 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h213 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic6 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact19 h214
    exact h213
private theorem fact98 : CompletelyNormalSpace (sp8) :=
  propLogic91 _ _ _ _ fact97 fact20 fact21 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic17 _ _ fact98 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp8)))
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic107 _ _ Shared00.fact103 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic102 _ _ _ _ _ fact59 fact60 fact99 fact100 («conditional_rule.wedge-contains-beta-nat» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact102 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact30 («conditional_rule.wedge-perfectly-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact103 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact27 («conditional_rule.wedge-hereditarily-paracompact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact104 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic70 _ _ Shared00.fact123 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic104 _ _ _ _ _ fact59 fact60 fact104 («conditional_rule.wedge-completely-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact106 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp8)))
private theorem fact107 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact106 («conditional_rule.wedge-hereditarily-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact37 («conditional_rule.wedge-scattered» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact109 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact43 («conditional_rule.wedge-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact110 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ Shared00.fact91 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : T2Space (sp1) :=
  propLogic99 _ _ _ _ _ fact59 fact60 fact22 fact110 («conditional_rule.wedge-t2» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact112 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact113 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact114 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic70 _ _ fact113 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
private theorem fact115 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic97 _ _ _ _ _ fact59 fact60 fact114 («conditional_rule.wedge-totally-separated» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact116 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic32 _ _ _ fact111 fact115 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact117 : CompletelyRegularSpace (sp8) :=
  propLogic151 _ _ _ _ fact20 fact21 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact118 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic29 _ _ _ _ fact117 fact22 fact95 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp8)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic103 _ _ _ _ _ fact59 fact60 fact118 («conditional_rule.wedge-f-space-reflection» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h257 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h256 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact105 h257
  exact h256
private theorem fact121 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact122 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact59 fact60 fact51 («conditional_rule.wedge-eberlein-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact123 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic100 _ _ _ _ _ fact59 fact60 fact50 («conditional_rule.wedge-corson-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact124 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact125 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact126 : PreconnectedSpace (sp8) :=
  propLogic150 _ _ _ fact125 fact40 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact127 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact128 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact129 : PreconnectedSpace (sp1) :=
  propLogic98 _ _ _ _ _ fact59 fact60 fact126 fact128 («conditional_rule.wedge-connected» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact130 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h276 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic3 _ _ Shared00.fact90 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact131 : CompactSpace (sp1) :=
  propLogic98 _ _ _ _ _ fact59 fact60 fact55 fact130 («conditional_rule.wedge-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact132 : ¬(Finite (sp5)) :=
  propLogic82 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact133 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact134 : ¬(Countable (sp5)) :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact135 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic82 _ _ _ Shared00.fact93 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact136 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic82 _ _ _ Shared00.fact92 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact122 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact138 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared00.fact109 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact139 : ¬(FirstCountableTopology (sp5)) :=
  propLogic82 _ _ _ Shared00.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact140 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic87 _ _ _ fact49 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact141 : ¬(SequentialSpace (sp5)) :=
  propLogic87 _ _ _ fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact142 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic87 _ _ _ fact9 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact143 : TopologyByExample.RadialSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact105 fact85 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact144 : SeqCompactSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact108 fact16 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact145 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic89 _ _ _ Shared00.fact117 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact146 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic90 _ _ _ Shared00.fact103 fact99 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact147 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact123 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact148 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic87 _ _ _ fact27 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact149 : CompletelyNormalSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact95 fact98 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact150 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact120 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic87 _ _ _ fact37 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic87 _ _ _ fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact153 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic82 _ _ _ Shared00.fact116 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact154 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact118 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact155 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic93 _ _ _ _ _ Shared00.fact90 fact55 Shared00.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact156 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact113 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact157 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic87 _ _ _ fact51 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact158 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic87 _ _ _ fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact159 : ¬(PreconnectedSpace (sp5)) :=
  have _h334 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h335 : Nonempty (sp8) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact160 : CompactSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact90 fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact161 : T2Space (sp5) :=
  propLogic83 _ _ _ Shared00.fact91 fact22 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact162 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic84 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
private theorem fact163 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic84 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact164 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic108 _ _ Shared01.fact111 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact165 : ¬(SecondCountableTopology (sp0)) :=
  propLogic77 _ _ _ _ _ fact162 fact163 fact164 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact166 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact167 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic77 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact50 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact168 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic73 _ _ _ _ _ fact162 fact163 fact167 («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact169 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact168 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact170 : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) ≤ Cardinal.continuum) :=
  propLogic74 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact43 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact171 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic76 _ _ _ _ _ fact162 fact163 fact170 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact172 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic77 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact42 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact173 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic73 _ _ _ _ _ fact162 fact163 fact172 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact174 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic108 _ _ Shared01.fact112 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact175 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic77 _ _ _ _ _ fact162 fact163 fact174 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact176 : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic74 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact52 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact177 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ _ _ fact162 fact163 fact176 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact178 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic74 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact64 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact179 : ¬(FirstCountableTopology (sp0)) :=
  propLogic76 _ _ _ _ _ fact162 fact163 fact178 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact180 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic76 _ _ _ _ _ Shared03.fact66 fact59 fact49 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact181 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic76 _ _ _ _ _ fact162 fact163 fact180 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact182 : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic73 _ _ _ _ _ Shared03.fact66 fact59 fact12 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact183 : ¬(SequentialSpace (sp0)) :=
  propLogic73 _ _ _ _ _ fact162 fact163 fact182 («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact184 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic76 _ _ _ _ _ Shared03.fact66 fact59 fact9 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact185 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic76 _ _ _ _ _ fact162 fact163 fact184 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact186 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic105 _ _ Shared01.fact120 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact187 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact188 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ fact187 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact189 : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic75 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact49 fact85 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact190 : TopologyByExample.RadialSpace (sp0) :=
  propLogic75 _ _ _ _ _ fact162 fact163 fact188 fact189 («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact191 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic105 _ _ Shared01.fact144 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact192 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic75 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact77 fact16 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact193 : SeqCompactSpace (sp0) :=
  propLogic75 _ _ _ _ _ fact162 fact163 fact191 fact192 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact194 : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact195 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic28 _ _ _ fact191 fact194 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h2 := h2))
private theorem fact196 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic186 _ _ _ _ _ fact162 fact163 fact195 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact197 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic107 _ _ Shared01.fact109 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem fact198 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic79 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact47 fact99 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact199 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic79 _ _ _ _ _ fact162 fact163 fact197 fact198 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact200 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic77 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact74 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact201 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic73 _ _ _ _ _ fact162 fact163 fact200 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact202 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic73 _ _ _ _ _ Shared03.fact66 fact59 fact27 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact203 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic73 _ _ _ _ _ fact162 fact163 fact202 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact204 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic105 _ _ Shared01.fact139 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact205 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic6 _ _ fact204 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact206 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic81 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact45 fact98 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact207 : CompletelyNormalSpace (sp0) :=
  propLogic81 _ _ _ _ _ fact162 fact163 fact205 fact206 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact208 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic77 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact69 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact209 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic73 _ _ _ _ _ fact162 fact163 fact208 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact210 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic105 _ _ Shared01.fact135 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
private theorem fact211 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic105 _ _ Shared01.fact118 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact212 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic145 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact213 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ Shared01.fact124 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact214 : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic32 _ _ _ fact186 fact164 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact215 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic35 _ _ _ _ _ fact212 fact213 fact186 fact214 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic77 _ _ _ _ _ fact162 fact163 fact215 («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact217 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact218 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic6 _ _ fact217 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact219 : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic5 _ _ fact164 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact220 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic10 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic77 _ _ _ _ _ fact162 fact163 fact220 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact222 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic75 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact41 fact22 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact223 : T2Space (sp0) :=
  propLogic75 _ _ _ _ _ fact162 fact163 fact213 fact222 («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact224 : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact225 : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic10 _ _ _ fact218 fact224 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact226 : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact225 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact227 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic77 _ _ _ _ _ fact162 fact163 fact226 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact228 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic32 _ _ _ fact223 fact227 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact229 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic33 _ _ _ _ _ fact212 fact213 fact194 fact197 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h4 := h4))
private theorem fact230 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic187 _ _ _ _ _ fact162 fact163 fact229 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact231 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic81 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact46 fact126 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact232 : PreconnectedSpace (sp0) :=
  propLogic81 _ _ _ _ _ fact162 fact163 fact218 fact231 («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact233 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic108 _ _ Shared01.fact137 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact234 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic77 _ _ _ _ _ fact162 fact163 fact233 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h488 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h479 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic12 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) fact232 fact234 h488
  exact h479
private theorem fact236 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact237 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic107 _ _ Shared01.fact122 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact238 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic74 _ _ _ _ _ fact162 fact163 fact237 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact239 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic107 _ _ Shared01.fact113 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact240 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic74 _ _ _ _ _ fact162 fact163 fact239 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact241 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic81 _ _ _ _ _ Shared03.fact66 fact59 Shared03.fact40 fact55 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact242 : CompactSpace (sp0) :=
  propLogic81 _ _ _ _ _ fact162 fact163 fact212 fact241 («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact243 : ¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic5 _ _ Shared02.fact139 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact244 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ _ _ Shared02.fact119 Shared02.fact120 Shared02.fact142 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact245 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic1 _ _ _ Shared02.fact120 Shared02.fact125 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact246 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 _ _ _ Shared02.fact123 Shared02.fact139 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem fact247 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic3 _ _ Shared02.fact126 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := by
  have h514 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.MeasureAlgebraTwoToC.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
  have h513 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := propLogic12 (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) Shared02.fact133 Shared02.fact142 h514
  exact h513
private theorem fact249 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic23 _ _ _ Shared02.fact145 Shared02.fact129 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact250 : ¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic5 _ _ Shared03.fact183 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact251 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic12 _ _ _ Shared03.fact180 Shared03.fact183 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
private theorem fact252 : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic3 _ _ Shared03.fact170 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := by
  have h524 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.MeasureAlgebraStoneSpace.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
  have h521 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := propLogic12 (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) fact252 Shared03.fact192 h524
  exact h521
private theorem fact254 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic23 _ _ _ Shared03.fact196 Shared03.fact177 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact255 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic5 _ _ Shared03.fact183 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact256 : ¬(SecondCountableTopology (sp3)) :=
  propLogic108 _ _ fact255 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact257 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact258 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact183 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact259 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact258 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact260 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic107 _ _ Shared03.fact174 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact261 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic105 _ _ Shared03.fact182 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact262 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic108 _ _ Shared03.fact185 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact263 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic105 _ _ Shared03.fact180 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact264 : ¬(FirstCountableTopology (sp3)) :=
  propLogic107 _ _ Shared03.fact187 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact265 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic108 _ _ Shared03.fact178 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact266 : ¬(SequentialSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact194 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact267 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic152 _ _ _ _ Shared03.fact170 Shared03.fact171 Shared03.fact181 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact268 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic108 _ _ Shared03.fact181 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact269 : ¬(SeqCompactSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact192 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact270 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h558 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic84 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact271 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic105 _ _ Shared03.fact173 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact272 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact191 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact273 : T2Space (sp3) :=
  propLogic3 _ _ Shared03.fact171 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact274 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic108 _ _ Shared03.fact175 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact275 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic1 _ _ _ fact273 fact274 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact276 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact190 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact277 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h573 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h576 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact279 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h580 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact280 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic5 _ _ fact279 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact281 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic108 _ _ Shared03.fact172 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact282 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic108 _ _ Shared03.fact184 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact283 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact186 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact284 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic107 _ _ Shared03.fact179 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact285 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact286 : PreconnectedSpace (sp3) :=
  propLogic6 _ _ fact285 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact287 : CompactSpace (sp3) :=
  have _h596 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic3 _ _ Shared03.fact170 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact288 : ¬(Finite (sp7)) :=
  propLogic82 _ _ _ Shared00.fact156 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact289 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic87 _ _ _ fact67 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact290 : ¬(Countable (sp7)) :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact291 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
private theorem fact292 : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic6 _ _ fact291 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem fact293 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic139 _ _ fact292 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)))
private theorem fact294 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic83 _ _ _ Shared00.fact128 fact293 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact295 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic20 _ _ _ _ fact55 fact22 fact293 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp8)) (h3 := h3))
private theorem fact296 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic83 _ _ _ Shared00.fact170 fact295 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact297 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact136 («conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact298 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ fact76 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact299 : ¬(FirstCountableTopology (sp7)) :=
  propLogic87 _ _ _ fact80 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact300 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic87 _ _ _ fact49 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact301 : ¬(SequentialSpace (sp7)) :=
  propLogic87 _ _ _ fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact302 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic87 _ _ _ fact9 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact303 : TopologyByExample.RadialSpace (sp7) :=
  propLogic83 _ _ _ Shared00.fact167 fact85 («conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact304 : SeqCompactSpace (sp7) :=
  propLogic83 _ _ _ Shared00.fact169 fact16 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact305 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic89 _ _ _ Shared00.fact161 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact306 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic90 _ _ _ Shared00.fact133 fact99 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact307 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact135 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact308 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact162 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact309 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact130 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact310 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact138 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact168 («conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact171 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact313 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic82 _ _ _ Shared00.fact154 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact314 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact157 («conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact315 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic93 _ _ _ _ _ Shared00.fact129 fact55 Shared00.fact163 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact316 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact147 («conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact317 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact148 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact318 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic82 _ _ _ Shared00.fact137 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact319 : ¬(PreconnectedSpace (sp7)) :=
  have _h659 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h660 : Nonempty (sp8) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact320 : CompactSpace (sp7) :=
  propLogic83 _ _ _ Shared00.fact129 fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact321 : T2Space (sp7) :=
  propLogic83 _ _ _ Shared00.fact149 fact22 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact322 : ¬(SecondCountableTopology (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact155 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact323 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact324 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic73 _ _ _ _ _ Shared00.fact159 fact59 fact67 («conditional_rule.wedge-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact325 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact326 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic81 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact128 fact293 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact327 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic75 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact170 fact295 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact328 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact136 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact329 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ _ _ Shared00.fact159 fact59 fact76 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact330 : ¬(FirstCountableTopology (sp2)) :=
  propLogic76 _ _ _ _ _ Shared00.fact159 fact59 fact80 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact331 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic76 _ _ _ _ _ Shared00.fact159 fact59 fact49 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact332 : ¬(SequentialSpace (sp2)) :=
  propLogic73 _ _ _ _ _ Shared00.fact159 fact59 fact12 («conditional_rule.wedge-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact333 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic76 _ _ _ _ _ Shared00.fact159 fact59 fact9 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact334 : TopologyByExample.RadialSpace (sp2) :=
  propLogic75 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact167 fact85 («conditional_rule.wedge-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact335 : SeqCompactSpace (sp2) :=
  propLogic75 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact169 fact16 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact336 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic186 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact161 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact337 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic79 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact133 fact99 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact338 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact135 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact339 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact162 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact340 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic74 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact130 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact341 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact138 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact168 («conditional_rule.wedge-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact171 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact344 : T2Space (sp2) :=
  propLogic75 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact149 fact22 («conditional_rule.wedge-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact345 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ Shared00.fact132 Shared00.fact146 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact346 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
private theorem fact347 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic77 _ _ _ _ _ Shared00.fact159 fact59 fact346 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact348 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic32 _ _ _ fact344 fact347 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact349 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic187 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact157 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h723 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h722 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact340 h723
  exact h722
private theorem fact351 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact352 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic74 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact148 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact353 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic74 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact137 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact354 : PreconnectedSpace (sp2) :=
  propLogic81 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact132 fact126 («conditional_rule.wedge-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact355 : CompactSpace (sp2) :=
  propLogic81 _ _ _ _ _ Shared00.fact159 fact59 Shared00.fact129 fact55 («conditional_rule.wedge-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact356 : ¬(Finite (sp8)) :=
  propLogic5 _ _ fact64 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp8)))
private theorem fact357 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact358 : ¬(Countable (sp8)) :=
  propLogic142 _ _ fact357 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact359 : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact360 : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact40 fact359 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact361 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic70 _ _ fact360 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact362 : TopologyByExample.ArcConnectedSpace (sp8) := TopologyByExample.LongCircle.arcConnectedSpace
private theorem fact363 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (sp8)))
private theorem fact364 : ¬(LocallyPathConnectedSpace (sp8)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h749 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp8)) → (LocallyPathConnectedSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp8) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp8))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp8))
  have h746 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic23 (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (LocallyPathConnectedSpace (sp8)) (TopologyByExample.PathPreconnectedSpace (sp8)) fact363 fact364 h749
  exact h746
private theorem fact366 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp8)))
private theorem fact367 : ¬(Finite (sp6)) :=
  propLogic64 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact368 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact110 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact369 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact368 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact370 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic66 _ _ _ Shared02.fact85 Shared03.fact131 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact371 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic66 _ _ _ Shared02.fact118 Shared03.fact167 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact372 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact373 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared02.fact97 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact374 : ¬(FirstCountableTopology (sp6)) :=
  propLogic64 _ _ _ Shared02.fact95 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact375 : FrechetUrysohnSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact99 Shared03.fact142 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact376 : SequentialSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact100 Shared03.fact143 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact377 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact101 Shared03.fact144 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact378 : TopologyByExample.RadialSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact114 Shared03.fact162 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact379 : SeqCompactSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact91 Shared03.fact166 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact380 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic94 _ _ _ Shared02.fact108 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact381 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic69 _ _ _ Shared02.fact92 Shared03.fact137 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact382 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact113 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact383 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact98 Shared03.fact152 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact384 : CompletelyNormalSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact87 Shared03.fact135 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact385 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact386 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact164 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact163 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact388 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic64 _ _ _ Shared02.fact107 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact389 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact109 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact390 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared02.fact86 Shared03.fact133 Shared02.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact391 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic64 _ _ _ Shared02.fact104 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact392 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact147 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact393 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic62 _ _ _ Shared03.fact140 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact394 : ¬(PreconnectedSpace (sp6)) :=
  have _h807 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h808 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact395 : CompactSpace (sp6) :=
  propLogic66 _ _ _ Shared02.fact86 Shared03.fact133 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact396 : T2Space (sp6) :=
  propLogic66 _ _ _ Shared02.fact90 Shared03.fact148 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
-- 0000000000001100000000000000: product(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact11, fact13, fact14, fact10, fact17, fact18, fact24, fact25, fact28, fact31, fact32, fact38, fact44, fact45, fact46, fact47, fact48, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (12288 : Nat).testBit i.val) :=
  Core.mk_realises 12288 (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_false fact10) (dec_true fact17) (dec_true fact18) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact38) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact56, fact23⟩, realises10⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact66, fact69, fact71, fact73, fact75, fact68, fact77, fact81, fact82, fact83, fact84, fact89, fact91, fact96, fact101, fact102, fact103, fact105, fact107, fact108, fact109, fact116, fact119, fact120, fact121, fact122, fact123, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact66) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact68) (dec_false fact77) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_true fact89) (dec_true fact91) (dec_true fact96) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact116) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact131, fact111⟩, realises15⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact132, fact134, fact135, fact136, fact137, fact133, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact133) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact160, fact161⟩, realises18⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact166, fact169, fact171, fact173, fact175, fact168, fact177, fact179, fact181, fact183, fact185, fact190, fact193, fact196, fact199, fact201, fact203, fact207, fact209, fact216, fact221, fact228, fact230, fact235, fact236, fact238, fact240, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false fact166) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact168) (dec_false fact177) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_true fact190) (dec_true fact193) (dec_true fact196) (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_true fact207) (dec_false fact209) (dec_false fact216) (dec_false fact221) (dec_false fact228) (dec_false fact230) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_true fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨fact242, fact223⟩, realises19⟩
-- 0000001000000010000011100000: measure-algebra-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) := ⟨Shared02.fact128, fact243, Shared02.fact122, Shared02.fact121, Shared02.fact137, Shared02.fact139, Shared02.fact123, Shared02.fact136, Shared02.fact130, Shared02.fact143, Shared02.fact132, fact244, Shared02.fact142, Shared02.fact134, Shared02.fact124, Shared02.fact141, fact245, Shared02.fact125, Shared02.fact140, fact246, Shared02.fact147, Shared02.fact126, fact247, fact248, Shared02.fact135, Shared02.fact138, Shared02.fact131, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.MeasureAlgebraTwoToC.Space) = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  Core.mk_realises 7356480 (dec_false Shared02.fact128) (dec_false fact243) (dec_false Shared02.fact122) (dec_false Shared02.fact121) (dec_false Shared02.fact137) (dec_false Shared02.fact139) (dec_true Shared02.fact123) (dec_false Shared02.fact136) (dec_false Shared02.fact130) (dec_false Shared02.fact143) (dec_false Shared02.fact132) (dec_false fact244) (dec_false Shared02.fact142) (dec_false Shared02.fact134) (dec_true Shared02.fact124) (dec_false Shared02.fact141) (dec_false fact245) (dec_false Shared02.fact125) (dec_false Shared02.fact140) (dec_false fact246) (dec_true Shared02.fact147) (dec_true Shared02.fact126) (dec_true fact247) (dec_false fact248) (dec_false Shared02.fact135) (dec_false Shared02.fact138) (dec_false Shared02.fact131) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraTwoToC.Space), inferInstance, ⟨Shared02.fact119, Shared02.fact120⟩, realises51⟩
-- 0001001000000010000011100000: measure-algebra-stone-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) := ⟨Shared03.fact172, fact250, Shared03.fact174, Shared03.fact182, Shared03.fact185, Shared03.fact183, Shared03.fact180, Shared03.fact187, Shared03.fact178, Shared03.fact194, Shared03.fact181, Shared03.fact193, Shared03.fact192, Shared03.fact188, Shared03.fact173, Shared03.fact191, Shared03.fact189, Shared03.fact175, Shared03.fact190, fact251, Shared03.fact198, Shared03.fact168, Shared03.fact169, fact253, Shared03.fact184, Shared03.fact186, Shared03.fact179, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.MeasureAlgebraStoneSpace.Space) = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  Core.mk_realises 7356488 (dec_false Shared03.fact172) (dec_false fact250) (dec_false Shared03.fact174) (dec_true Shared03.fact182) (dec_false Shared03.fact185) (dec_false Shared03.fact183) (dec_true Shared03.fact180) (dec_false Shared03.fact187) (dec_false Shared03.fact178) (dec_false Shared03.fact194) (dec_false Shared03.fact181) (dec_false Shared03.fact193) (dec_false Shared03.fact192) (dec_false Shared03.fact188) (dec_true Shared03.fact173) (dec_false Shared03.fact191) (dec_false Shared03.fact189) (dec_false Shared03.fact175) (dec_false Shared03.fact190) (dec_false fact251) (dec_true Shared03.fact198) (dec_true Shared03.fact168) (dec_true Shared03.fact169) (dec_false fact253) (dec_false Shared03.fact184) (dec_false Shared03.fact186) (dec_false Shared03.fact179) (dec_false fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraStoneSpace.Space), inferInstance, ⟨Shared03.fact170, Shared03.fact171⟩, realises80⟩
-- 0001001000000110000000000001: uniform-cone(measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) := ⟨fact257, fact259, fact260, fact261, fact262, fact258, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact275, fact274, fact276, fact277, fact278, fact280, fact279, fact281, fact282, fact283, fact284, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  Core.mk_realises 134242376 (dec_false fact257) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact258) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_false fact272) (dec_false fact275) (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280) (dec_false fact279) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact287, fact273⟩, realises82⟩
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact288, fact290, fact294, fact296, fact297, fact289, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false fact288) (dec_false fact290) (dec_true fact294) (dec_true fact296) (dec_false fact297) (dec_false fact289) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact320, fact321⟩, realises96⟩
-- 0011000000011100000000000001: wedge(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact323, fact325, fact326, fact327, fact328, fact324, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact348, fact349, fact350, fact351, fact352, fact353, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  Core.mk_realises 134232076 (dec_false fact323) (dec_false fact325) (dec_true fact326) (dec_true fact327) (dec_false fact328) (dec_false fact324) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact355, fact344⟩, realises97⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact356, fact358, fact293, fact295, fact74, fact67, fact76, fact80, fact49, fact12, fact9, fact85, fact16, fact95, fact99, fact30, fact27, fact98, fact106, fact37, fact43, fact361, fact118, fact365, fact366, fact51, fact50, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false fact356) (dec_false fact358) (dec_true fact293) (dec_true fact295) (dec_false fact74) (dec_false fact67) (dec_false fact76) (dec_false fact80) (dec_false fact49) (dec_false fact12) (dec_false fact9) (dec_true fact85) (dec_true fact16) (dec_true fact95) (dec_false fact99) (dec_false fact30) (dec_false fact27) (dec_true fact98) (dec_false fact106) (dec_false fact37) (dec_false fact43) (dec_false fact361) (dec_false fact118) (dec_false fact365) (dec_false fact366) (dec_false fact51) (dec_false fact50) (dec_true fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact55, fact22⟩, realises101⟩
-- 0011000011111100110000000000: sum(fort-uncountable, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact367, fact369, fact370, fact371, fact372, fact368, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212748 : Nat).testBit i.val) :=
  Core.mk_realises 212748 (dec_false fact367) (dec_false fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372) (dec_false fact368) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212748 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact395, fact396⟩, realises123⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
