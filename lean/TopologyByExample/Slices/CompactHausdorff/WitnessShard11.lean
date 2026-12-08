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
  propLogic68 _ _ Shared01.fact126 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact1 : ¬(Finite (sp4)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact2 : ¬(Countable (sp4)) :=
  have _h7 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h8 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared01.fact133 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact3 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h11 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h12 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared01.fact119 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h15 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h16 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared01.fact118 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h19 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h20 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared01.fact148 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h23 : Nonempty (sp8) := inferInstance
  propLogic68 _ _ Shared01.fact132 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact7 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h26 : Nonempty (sp8) := inferInstance
  propLogic68 _ _ Shared01.fact135 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact8 : ¬(FirstCountableTopology (sp4)) :=
  have _h29 : Nonempty (sp8) := inferInstance
  propLogic68 _ _ Shared01.fact145 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact9 : ¬(TopologyByExample.CountablyTightSpace (sp8)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
private theorem fact10 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic142 _ _ _ _ _ _ _ Shared01.fact150 fact9 Shared01.fact143 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact11 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact12 : ¬(SequentialSpace (sp8)) := TopologyByExample.LongCircle.not_sequentialSpace
private theorem fact13 : ¬(SequentialSpace (sp4)) :=
  have _h36 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h37 : Nonempty (sp8) := inferInstance
  propLogic143 _ _ _ fact12 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h40 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h41 : Nonempty (sp8) := inferInstance
  propLogic143 _ _ _ fact9 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact15 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact16 : SeqCompactSpace (sp8) :=
  propLogic95 _ _ fact15 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact17 : SeqCompactSpace (sp4) :=
  propLogic141 _ _ _ Shared01.fact134 fact16 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact18 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h48 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h49 : Nonempty (sp8) := inferInstance
  propLogic96 _ _ _ Shared01.fact143 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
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
    have h54 : T2Space TopologyByExample.OpenLongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact19 h55
    exact h54
private theorem fact21 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact22 : T2Space (sp8) :=
  propLogic92 _ _ _ fact20 fact21 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact23 : T2Space (sp4) :=
  propLogic141 _ _ _ Shared01.fact117 fact22 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact24 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic28 _ _ _ fact23 fact17 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact25 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h60 : Nonempty (sp8) := inferInstance
  propLogic68 _ _ Shared01.fact149 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact26 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact27 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic68 _ _ fact26 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h65 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h66 : Nonempty (sp8) := inferInstance
  propLogic143 _ _ _ fact27 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact29 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact30 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic68 _ _ fact29 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact31 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic176 _ _ _ _ _ _ _ _ _ Shared01.fact116 Shared01.fact150 Shared01.fact140 fact30 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact32 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h73 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h74 : Nonempty (sp8) := inferInstance
  propLogic144 _ _ _ Shared01.fact146 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact33 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
private theorem fact34 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem fact35 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem fact36 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic38 _ _ _ fact33 fact35 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact37 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic140 _ _ fact36 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
private theorem fact38 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h83 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h84 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact37 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact40 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic68 _ _ fact42 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h95 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h96 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact45 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h99 : Nonempty (sp8) := inferInstance
  propLogic68 _ _ Shared01.fact142 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact46 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h102 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h103 : Nonempty (sp8) := inferInstance
  propLogic144 _ _ _ Shared01.fact144 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact47 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h106 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h107 : Nonempty (sp8) := inferInstance
  propLogic164 _ _ _ _ _ Shared01.fact116 Shared01.fact147 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact48 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h110 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h111 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared01.fact139 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact49 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp8)))
private theorem fact50 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact51 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic8 _ _ fact50 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp8)))
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h120 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h121 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact51 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact53 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h124 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h125 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact50 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact54 : ¬(PreconnectedSpace (sp4)) :=
  have _h128 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h129 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared01.fact128 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact55 : CompactSpace (sp8) :=
  propLogic91 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact56 : CompactSpace (sp4) :=
  propLogic141 _ _ _ Shared01.fact116 fact55 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact57 : ¬(Finite (sp7)) :=
  propLogic89 _ _ _ Shared00.fact194 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact58 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact59 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact58 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact60 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic140 _ _ fact59 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact61 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic94 _ _ _ fact60 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact62 : ¬(Countable (sp7)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact63 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
private theorem fact64 : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic1 _ _ fact63 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem fact65 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic137 _ _ fact64 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ Shared00.fact166 fact65 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact67 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic33 _ _ _ _ fact55 fact22 fact65 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp8)) (h3 := h3))
private theorem fact68 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic90 _ _ _ Shared00.fact208 fact67 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact69 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact174 («conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact70 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic140 _ _ fact58 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact71 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ fact70 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact72 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact74 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact73 fact26 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact75 : ¬(FirstCountableTopology (sp8)) :=
  propLogic93 _ _ _ fact72 fact74 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact76 : ¬(FirstCountableTopology (sp7)) :=
  propLogic94 _ _ _ fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact77 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic94 _ _ _ fact49 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact78 : ¬(SequentialSpace (sp7)) :=
  propLogic94 _ _ _ fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact79 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic94 _ _ _ fact9 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact80 : TopologyByExample.RadialSpace (sp8) := TopologyByExample.CompactHausdorff.longCircle_radial
private theorem fact81 : TopologyByExample.RadialSpace (sp7) :=
  propLogic90 _ _ _ Shared00.fact205 fact80 («conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact82 : SeqCompactSpace (sp7) :=
  propLogic90 _ _ _ Shared00.fact207 fact16 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact83 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic96 _ _ _ Shared00.fact199 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h185 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h184 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact19 h185
    exact h184
private theorem fact85 : CompletelyNormalSpace (sp8) :=
  propLogic98 _ _ _ _ fact84 fact20 fact21 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic15 _ _ fact85 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp8)))
private theorem fact87 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic97 _ _ _ Shared00.fact171 fact86 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact88 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact173 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact89 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact200 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact90 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact168 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact91 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact176 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact92 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact206 («conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact209 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact94 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic89 _ _ _ Shared00.fact192 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact95 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact195 («conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact96 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared00.fact167 fact55 Shared00.fact201 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact97 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact185 («conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact98 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact186 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact99 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact175 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact100 : ¬(PreconnectedSpace (sp7)) :=
  have _h214 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h215 : Nonempty (sp8) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact101 : CompactSpace (sp7) :=
  propLogic90 _ _ _ Shared00.fact167 fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact102 : T2Space (sp7) :=
  propLogic90 _ _ _ Shared00.fact187 fact22 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact103 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ Shared01.fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact104 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact132 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact105 : ¬(Countable (sp5)) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact106 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared01.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact107 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic89 _ _ _ Shared01.fact118 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact108 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact148 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact109 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared01.fact135 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact110 : ¬(FirstCountableTopology (sp5)) :=
  propLogic89 _ _ _ Shared01.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact111 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic94 _ _ _ fact49 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact112 : ¬(SequentialSpace (sp5)) :=
  propLogic94 _ _ _ fact12 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact113 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic94 _ _ _ fact9 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact114 : TopologyByExample.RadialSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact131 fact80 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact115 : SeqCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact134 fact16 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact116 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic96 _ _ _ Shared01.fact143 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact117 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic97 _ _ _ Shared01.fact129 fact86 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact118 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact149 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact119 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic94 _ _ _ fact27 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact120 : CompletelyNormalSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact121 fact85 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact121 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact146 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact122 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic94 _ _ _ fact37 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact43 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact124 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic89 _ _ _ Shared01.fact142 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact125 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact144 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact126 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared01.fact116 fact55 Shared01.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact127 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic89 _ _ _ Shared01.fact139 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact128 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic94 _ _ _ fact51 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic94 _ _ _ fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact130 : ¬(PreconnectedSpace (sp5)) :=
  have _h276 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h277 : Nonempty (sp8) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact131 : CompactSpace (sp5) :=
  propLogic90 _ _ _ Shared01.fact116 fact55 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact132 : T2Space (sp5) :=
  propLogic90 _ _ _ Shared01.fact117 fact22 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact133 : ¬(Finite (sp6)) :=
  propLogic62 _ _ _ Shared00.fact116 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact134 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic62 _ _ _ Shared00.fact121 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact135 : ¬(Countable (sp6)) :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact136 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic64 _ _ _ Shared00.fact96 Shared02.fact110 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact137 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic64 _ _ _ Shared00.fact129 Shared02.fact146 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact138 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic62 _ _ _ Shared00.fact107 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact139 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared00.fact108 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact140 : ¬(FirstCountableTopology (sp6)) :=
  propLogic62 _ _ _ Shared00.fact106 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact141 : FrechetUrysohnSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact110 Shared02.fact121 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact142 : SequentialSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact111 Shared02.fact122 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact143 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact112 Shared02.fact123 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact144 : TopologyByExample.RadialSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact125 Shared02.fact141 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact145 : SeqCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact102 Shared02.fact145 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact146 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic71 _ _ _ Shared00.fact119 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact147 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic67 _ _ _ Shared00.fact103 Shared02.fact116 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact148 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic62 _ _ _ Shared00.fact124 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact149 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact109 Shared02.fact131 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact150 : CompletelyNormalSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact98 Shared02.fact114 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact151 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic62 _ _ _ Shared00.fact122 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact152 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact143 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact142 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact154 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic62 _ _ _ Shared00.fact118 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact155 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic62 _ _ _ Shared00.fact120 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact156 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared00.fact97 Shared02.fact112 Shared00.fact123 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact157 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic62 _ _ _ Shared00.fact115 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact158 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact126 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact159 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic60 _ _ _ Shared02.fact119 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact160 : ¬(PreconnectedSpace (sp6)) :=
  have _h338 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h339 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact161 : CompactSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact97 Shared02.fact112 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact162 : T2Space (sp6) :=
  propLogic64 _ _ _ Shared00.fact101 Shared02.fact127 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact163 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
private theorem fact164 : ¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic3 _ _ Shared03.fact171 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact165 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic49 _ _ _ _ Shared03.fact165 Shared03.fact168 Shared03.fact175 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3))
private theorem fact166 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic10 _ _ _ _ Shared03.fact165 Shared03.fact168 fact165 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic8 _ _ fact166 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact168 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ _ Shared03.fact165 fact163 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact169 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic56 _ _ _ Shared03.fact169 fact168 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact170 : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic5 _ _ Shared03.fact165 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact171 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic177 _ _ _ _ _ Shared03.fact165 Shared03.fact168 Shared03.fact166 Shared03.fact175 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem fact172 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ _ fact170 fact171 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact173 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic177 _ _ _ _ _ Shared03.fact165 Shared03.fact168 Shared03.fact166 Shared03.fact175 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem fact174 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 _ _ _ _ Shared03.fact165 Shared03.fact168 fact171 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact175 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic5 _ _ Shared03.fact167 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact176 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic55 _ _ _ _ _ fact175 Shared03.fact165 Shared03.fact168 fact163 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem fact177 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic24 _ _ _ fact170 fact166 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact178 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic21 _ _ _ _ Shared03.fact165 Shared03.fact168 fact169 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact179 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact180 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic3 _ _ Shared03.fact171 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact181 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ _ Shared03.fact166 Shared03.fact171 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := by
  have h382 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.MeasureAlgebraTwoToC.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
  have h381 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := propLogic9 (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) fact170 fact171 h382
  exact h381
private theorem fact183 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic7 _ _ _ fact163 Shared03.fact170 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem fact184 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ _ Shared03.fact166 fact167 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem fact185 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact186 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic17 _ _ _ Shared03.fact173 fact168 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact187 : ¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic3 _ _ Shared02.fact162 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ _ Shared02.fact159 Shared02.fact162 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
private theorem fact189 : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic5 _ _ Shared02.fact149 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := by
  have h398 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.MeasureAlgebraStoneSpace.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
  have h395 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := propLogic9 (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) fact189 Shared02.fact171 h398
  exact h395
private theorem fact191 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic17 _ _ _ Shared02.fact175 Shared02.fact156 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact192 : T1Space (sp8) :=
  propLogic137 _ _ fact72 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact193 : TopologyByExample.HasClosedPoint (sp8) :=
  have _h406 : Nonempty (sp8) := inferInstance
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (sp8)))
private theorem fact194 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic91 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact195 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact196 : ¬(SecondCountableTopology (sp8)) :=
  propLogic68 _ _ fact195 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact197 : ¬(SecondCountableTopology (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact196 («conditional_rule.wedge-second-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact198 : ¬(Finite (sp1)) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact199 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact60 («conditional_rule.wedge-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact200 : ¬(Countable (sp1)) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact201 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic88 _ _ Shared01.fact119 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact202 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic119 _ _ _ _ _ fact193 fact194 fact201 («conditional_rule.wedge-cardinality-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact203 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic88 _ _ Shared01.fact118 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact204 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic178 _ _ _ _ _ fact193 fact194 fact203 («conditional_rule.wedge-weight-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact206 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact205 («conditional_rule.wedge-metrizable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact207 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic115 _ _ _ _ _ fact193 fact194 fact70 («conditional_rule.wedge-countable-chain-condition» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact208 : ¬(FirstCountableTopology (sp1)) :=
  propLogic115 _ _ _ _ _ fact193 fact194 fact75 («conditional_rule.wedge-first-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact209 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact193 fact194 fact49 («conditional_rule.wedge-frechet-urysohn» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact210 : ¬(SequentialSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact12 («conditional_rule.wedge-sequential» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact211 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact193 fact194 fact9 («conditional_rule.wedge-countable-tightness» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact212 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic78 _ _ Shared01.fact115 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact213 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 _ _ fact212 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact214 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 _ _ fact213 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact215 : TopologyByExample.RadialSpace (sp1) :=
  propLogic114 _ _ _ _ _ fact193 fact194 fact80 fact214 («conditional_rule.wedge-radial» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact216 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic78 _ _ Shared01.fact134 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact217 : SeqCompactSpace (sp1) :=
  propLogic114 _ _ _ _ _ fact193 fact194 fact16 fact216 («conditional_rule.wedge-sequentially-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact218 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
private theorem fact219 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ fact218 fact35 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact220 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic41 _ _ _ fact72 fact219 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem fact221 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
private theorem fact222 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic116 _ _ _ _ _ fact193 fact194 fact221 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact223 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic88 _ _ Shared01.fact129 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact224 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic117 _ _ _ _ _ fact193 fact194 fact86 fact223 («conditional_rule.wedge-contains-beta-nat» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact225 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact30 («conditional_rule.wedge-perfectly-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact226 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact27 («conditional_rule.wedge-hereditarily-paracompact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact227 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic68 _ _ Shared01.fact149 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact228 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic119 _ _ _ _ _ fact193 fact194 fact227 («conditional_rule.wedge-completely-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact229 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp8)))
private theorem fact230 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact229 («conditional_rule.wedge-hereditarily-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact231 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact37 («conditional_rule.wedge-scattered» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact43 («conditional_rule.wedge-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact233 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic5 _ _ Shared01.fact117 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact234 : T2Space (sp1) :=
  propLogic114 _ _ _ _ _ fact193 fact194 fact22 fact233 («conditional_rule.wedge-t2» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact235 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ _ fact40 fact35 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact236 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact235 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact237 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic68 _ _ fact236 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
private theorem fact238 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact193 fact194 fact237 («conditional_rule.wedge-totally-separated» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact239 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic39 _ _ _ fact234 fact238 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact240 : CompletelyRegularSpace (sp8) :=
  propLogic149 _ _ _ _ fact20 fact21 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact241 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic18 _ _ _ _ fact240 fact22 fact221 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp8)))
private theorem fact242 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic118 _ _ _ _ _ fact193 fact194 fact241 («conditional_rule.wedge-f-space-reflection» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h505 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h504 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact228 h505
  exact h504
private theorem fact244 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic8 _ _ fact207 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact245 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact193 fact194 fact51 («conditional_rule.wedge-eberlein-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact246 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact193 fact194 fact50 («conditional_rule.wedge-corson-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact247 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact248 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact249 : PreconnectedSpace (sp8) :=
  propLogic148 _ _ _ fact248 fact40 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact250 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact251 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact252 : PreconnectedSpace (sp1) :=
  propLogic113 _ _ _ _ _ fact193 fact194 fact249 fact251 («conditional_rule.wedge-connected» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact253 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h524 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic5 _ _ Shared01.fact116 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact254 : CompactSpace (sp1) :=
  propLogic113 _ _ _ _ _ fact193 fact194 fact55 fact253 («conditional_rule.wedge-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact255 : ¬(SecondCountableTopology (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact193 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact256 : ¬(Finite (sp2)) :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact257 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic103 _ _ _ _ _ Shared00.fact197 fact193 fact60 («conditional_rule.wedge-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact258 : ¬(Countable (sp2)) :=
  propLogic3 _ _ fact257 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact259 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic111 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact166 fact65 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact260 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact208 fact67 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact261 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact174 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact262 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic106 _ _ _ _ _ Shared00.fact197 fact193 fact70 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact263 : ¬(FirstCountableTopology (sp2)) :=
  propLogic106 _ _ _ _ _ Shared00.fact197 fact193 fact75 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact264 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic106 _ _ _ _ _ Shared00.fact197 fact193 fact49 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact265 : ¬(SequentialSpace (sp2)) :=
  propLogic103 _ _ _ _ _ Shared00.fact197 fact193 fact12 («conditional_rule.wedge-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact266 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic106 _ _ _ _ _ Shared00.fact197 fact193 fact9 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact267 : TopologyByExample.RadialSpace (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact205 fact80 («conditional_rule.wedge-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact268 : SeqCompactSpace (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact207 fact16 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact269 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic179 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact199 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact270 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic109 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact171 fact86 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact271 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact173 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact272 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact200 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact273 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic104 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact168 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact274 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact176 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact275 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact206 («conditional_rule.wedge-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact276 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact209 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact277 : T2Space (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact187 fact22 («conditional_rule.wedge-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact278 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic24 _ _ _ Shared00.fact170 Shared00.fact184 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact279 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ fact278 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact197 fact193 fact279 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact281 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic39 _ _ _ fact277 fact280 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact282 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic180 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact195 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h584 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h583 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact273 h584
  exact h583
private theorem fact284 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic8 _ _ fact262 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact285 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic104 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact186 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact286 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic104 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact175 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact287 : PreconnectedSpace (sp2) :=
  propLogic111 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact170 fact249 («conditional_rule.wedge-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact288 : CompactSpace (sp2) :=
  propLogic111 _ _ _ _ _ Shared00.fact197 fact193 Shared00.fact167 fact55 («conditional_rule.wedge-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact289 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic3 _ _ Shared02.fact162 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact290 : ¬(SecondCountableTopology (sp3)) :=
  propLogic74 _ _ fact289 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact291 : ¬(Finite (sp3)) :=
  propLogic3 _ _ fact290 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact292 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact162 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact293 : ¬(Countable (sp3)) :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact294 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic88 _ _ Shared02.fact153 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact295 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic78 _ _ Shared02.fact161 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact296 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic74 _ _ Shared02.fact164 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact297 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic78 _ _ Shared02.fact159 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact298 : ¬(FirstCountableTopology (sp3)) :=
  propLogic88 _ _ Shared02.fact166 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact299 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic74 _ _ Shared02.fact157 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact300 : ¬(SequentialSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact173 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact301 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic152 _ _ _ _ Shared02.fact149 Shared02.fact150 Shared02.fact160 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact302 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic74 _ _ Shared02.fact160 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact303 : ¬(SeqCompactSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact171 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact304 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h626 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic91 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact305 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic78 _ _ Shared02.fact152 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact306 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact170 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact307 : T2Space (sp3) :=
  propLogic5 _ _ Shared02.fact150 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact308 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic74 _ _ Shared02.fact154 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact309 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic6 _ _ _ fact307 fact308 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact310 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact169 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h641 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic70 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h644 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic70 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact313 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h648 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic70 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact314 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact315 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic74 _ _ Shared02.fact151 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact316 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic17 _ _ _ fact295 fact292 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (sp3)))
private theorem fact317 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact165 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact318 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic88 _ _ Shared02.fact158 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact319 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact320 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact321 : CompactSpace (sp3) :=
  have _h664 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic5 _ _ Shared02.fact149 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact322 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic91 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
private theorem fact323 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic91 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact324 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic74 _ _ Shared02.fact47 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact325 : ¬(SecondCountableTopology (sp0)) :=
  propLogic107 _ _ _ _ _ fact322 fact323 fact324 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact326 : ¬(Finite (sp0)) :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact327 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact118 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact328 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact322 fact323 fact327 («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact329 : ¬(Countable (sp0)) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact330 : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) ≤ Cardinal.continuum) :=
  propLogic104 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact111 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact331 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic106 _ _ _ _ _ fact322 fact323 fact330 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact332 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact110 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact333 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic103 _ _ _ _ _ fact322 fact323 fact332 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact334 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic74 _ _ Shared02.fact48 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact335 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact322 fact323 fact334 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact336 : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic104 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact120 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact337 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic106 _ _ _ _ _ fact322 fact323 fact336 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact338 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic104 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact132 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact339 : ¬(FirstCountableTopology (sp0)) :=
  propLogic106 _ _ _ _ _ fact322 fact323 fact338 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact340 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic106 _ _ _ _ _ Shared03.fact134 fact193 fact49 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact341 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic106 _ _ _ _ _ fact322 fact323 fact340 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact342 : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic103 _ _ _ _ _ Shared03.fact134 fact193 fact12 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact343 : ¬(SequentialSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact322 fact323 fact342 («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact344 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic106 _ _ _ _ _ Shared03.fact134 fact193 fact9 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact345 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic106 _ _ _ _ _ fact322 fact323 fact344 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact346 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact56 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact347 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic5 _ _ fact346 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact348 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic5 _ _ fact347 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact349 : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic105 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact117 fact80 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact350 : TopologyByExample.RadialSpace (sp0) :=
  propLogic105 _ _ _ _ _ fact322 fact323 fact348 fact349 («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact351 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact78 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact352 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic105 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact145 fact16 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact353 : SeqCompactSpace (sp0) :=
  propLogic105 _ _ _ _ _ fact322 fact323 fact351 fact352 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact354 : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact355 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic31 _ _ _ fact351 fact354 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h2 := h2))
private theorem fact356 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic179 _ _ _ _ _ fact322 fact323 fact355 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact357 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic88 _ _ Shared02.fact45 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem fact358 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic109 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact115 fact86 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact359 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic109 _ _ _ _ _ fact322 fact323 fact357 fact358 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact360 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact142 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact361 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact322 fact323 fact360 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact362 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic103 _ _ _ _ _ Shared03.fact134 fact193 fact27 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact363 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact322 fact323 fact362 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact364 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact75 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact365 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact366 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic111 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact113 fact85 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact367 : CompletelyNormalSpace (sp0) :=
  propLogic111 _ _ _ _ _ fact322 fact323 fact365 fact366 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact368 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact137 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact369 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact322 fact323 fact368 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact370 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact71 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
private theorem fact371 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact54 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact372 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic141 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact373 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic5 _ _ Shared02.fact60 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact374 : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic39 _ _ _ fact346 fact324 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic42 _ _ _ _ _ fact372 fact373 fact346 fact374 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact376 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact322 fact323 fact375 («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact377 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact378 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact379 : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic3 _ _ fact324 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact380 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic24 _ _ _ fact378 fact379 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact322 fact323 fact380 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact382 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic105 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact109 fact22 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact383 : T2Space (sp0) :=
  propLogic105 _ _ _ _ _ fact322 fact323 fact373 fact382 («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact384 : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic3 _ _ fact334 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact385 : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic24 _ _ _ fact378 fact384 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact386 : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic8 _ _ fact385 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact387 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact322 fact323 fact386 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact388 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic39 _ _ _ fact383 fact387 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact389 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic34 _ _ _ _ _ fact372 fact373 fact354 fact357 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h4 := h4))
private theorem fact390 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic180 _ _ _ _ _ fact322 fact323 fact389 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact391 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic111 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact114 fact249 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact392 : PreconnectedSpace (sp0) :=
  propLogic111 _ _ _ _ _ fact322 fact323 fact378 fact391 («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact393 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic74 _ _ Shared02.fact73 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact394 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact322 fact323 fact393 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h813 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h804 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic9 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) fact392 fact394 h813
  exact h804
private theorem fact396 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic8 _ _ fact337 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact397 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic88 _ _ Shared02.fact58 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact398 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic104 _ _ _ _ _ fact322 fact323 fact397 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact399 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic88 _ _ Shared02.fact49 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact400 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic104 _ _ _ _ _ fact322 fact323 fact399 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact401 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic111 _ _ _ _ _ Shared03.fact134 fact193 Shared03.fact108 fact55 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact402 : CompactSpace (sp0) :=
  propLogic111 _ _ _ _ _ fact322 fact323 fact372 fact401 («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact403 : ¬(Finite (sp8)) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp8)))
private theorem fact404 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact405 : ¬(Countable (sp8)) :=
  propLogic140 _ _ fact404 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact406 : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact58 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact407 : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ _ fact40 fact406 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact408 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic68 _ _ fact407 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact409 : TopologyByExample.ArcConnectedSpace (sp8) := TopologyByExample.LongCircle.arcConnectedSpace
private theorem fact410 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic5 _ _ fact409 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (sp8)))
private theorem fact411 : ¬(LocallyPathConnectedSpace (sp8)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h843 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp8)) → (LocallyPathConnectedSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp8) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp8))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp8))
  have h840 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic17 (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (LocallyPathConnectedSpace (sp8)) (TopologyByExample.PathPreconnectedSpace (sp8)) fact410 fact411 h843
  exact h840
private theorem fact413 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic8 _ _ fact70 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp8)))
-- 0000000000001100000000000000: product(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact11, fact13, fact14, fact10, fact17, fact18, fact24, fact25, fact28, fact31, fact32, fact38, fact44, fact45, fact46, fact47, fact48, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (12288 : Nat).testBit i.val) :=
  Core.mk_realises 12288 (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact11) (dec_false fact13) (dec_false fact14) (dec_false fact10) (dec_true fact17) (dec_true fact18) (dec_false fact24) (dec_false fact25) (dec_false fact28) (dec_false fact31) (dec_false fact32) (dec_false fact38) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact56, fact23⟩, realises0⟩
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact57, fact62, fact66, fact68, fact69, fact61, fact71, fact76, fact77, fact78, fact79, fact81, fact82, fact83, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false fact57) (dec_false fact62) (dec_true fact66) (dec_true fact68) (dec_false fact69) (dec_false fact61) (dec_false fact71) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact101, fact102⟩, realises9⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact103, fact105, fact106, fact107, fact108, fact104, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact104) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact131, fact132⟩, realises22⟩
-- 0011000011111100110000000000: sum(fort-uncountable, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact133, fact135, fact136, fact137, fact138, fact134, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212748 : Nat).testBit i.val) :=
  Core.mk_realises 212748 (dec_false fact133) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_false fact134) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212748 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact161, fact162⟩, realises26⟩
-- 0000001000000010000011100000: measure-algebra-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) := ⟨fact163, fact164, fact165, Shared03.fact175, fact167, Shared03.fact171, Shared03.fact166, fact166, fact169, fact172, fact173, fact174, fact171, Shared03.fact170, fact176, fact177, fact178, fact179, fact180, fact181, Shared03.fact176, Shared03.fact167, fact175, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.MeasureAlgebraTwoToC.Space) = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  Core.mk_realises 7356480 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false Shared03.fact175) (dec_false fact167) (dec_false Shared03.fact171) (dec_true Shared03.fact166) (dec_false fact166) (dec_false fact169) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact171) (dec_false Shared03.fact170) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true Shared03.fact176) (dec_true Shared03.fact167) (dec_true fact175) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraTwoToC.Space), inferInstance, ⟨Shared03.fact165, Shared03.fact168⟩, realises77⟩
-- 0001001000000010000011100000: measure-algebra-stone-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) := ⟨Shared02.fact151, fact187, Shared02.fact153, Shared02.fact161, Shared02.fact164, Shared02.fact162, Shared02.fact159, Shared02.fact166, Shared02.fact157, Shared02.fact173, Shared02.fact160, Shared02.fact172, Shared02.fact171, Shared02.fact167, Shared02.fact152, Shared02.fact170, Shared02.fact168, Shared02.fact154, Shared02.fact169, fact188, Shared02.fact177, Shared02.fact147, Shared02.fact148, fact190, Shared02.fact163, Shared02.fact165, Shared02.fact158, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.MeasureAlgebraStoneSpace.Space) = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  Core.mk_realises 7356488 (dec_false Shared02.fact151) (dec_false fact187) (dec_false Shared02.fact153) (dec_true Shared02.fact161) (dec_false Shared02.fact164) (dec_false Shared02.fact162) (dec_true Shared02.fact159) (dec_false Shared02.fact166) (dec_false Shared02.fact157) (dec_false Shared02.fact173) (dec_false Shared02.fact160) (dec_false Shared02.fact172) (dec_false Shared02.fact171) (dec_false Shared02.fact167) (dec_true Shared02.fact152) (dec_false Shared02.fact170) (dec_false Shared02.fact168) (dec_false Shared02.fact154) (dec_false Shared02.fact169) (dec_false fact188) (dec_true Shared02.fact177) (dec_true Shared02.fact147) (dec_true Shared02.fact148) (dec_false fact190) (dec_false Shared02.fact163) (dec_false Shared02.fact165) (dec_false Shared02.fact158) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraStoneSpace.Space), inferInstance, ⟨Shared02.fact149, Shared02.fact150⟩, realises78⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact198, fact200, fact202, fact204, fact206, fact199, fact207, fact208, fact209, fact210, fact211, fact215, fact217, fact222, fact224, fact225, fact226, fact228, fact230, fact231, fact232, fact239, fact242, fact243, fact244, fact245, fact246, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact199) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact215) (dec_true fact217) (dec_true fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact228) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact239) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact254, fact234⟩, realises136⟩
-- 0011000000011100000000000001: wedge(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact256, fact258, fact259, fact260, fact261, fact257, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact281, fact282, fact283, fact284, fact285, fact286, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  Core.mk_realises 134232076 (dec_false fact256) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261) (dec_false fact257) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact288, fact277⟩, realises138⟩
-- 0001001000000110000000000001: uniform-cone(measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) := ⟨fact291, fact293, fact294, fact295, fact296, fact292, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact309, fact308, fact310, fact311, fact312, fact314, fact313, fact315, fact316, fact317, fact318, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  Core.mk_realises 134242376 (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact292) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_false fact309) (dec_false fact308) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact314) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact321, fact307⟩, realises147⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact326, fact329, fact331, fact333, fact335, fact328, fact337, fact339, fact341, fact343, fact345, fact350, fact353, fact356, fact359, fact361, fact363, fact367, fact369, fact376, fact381, fact388, fact390, fact395, fact396, fact398, fact400, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false fact326) (dec_false fact329) (dec_false fact331) (dec_false fact333) (dec_false fact335) (dec_false fact328) (dec_false fact337) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_true fact350) (dec_true fact353) (dec_true fact356) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_true fact367) (dec_false fact369) (dec_false fact376) (dec_false fact381) (dec_false fact388) (dec_false fact390) (dec_false fact395) (dec_false fact396) (dec_false fact398) (dec_false fact400) (dec_true fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨fact402, fact383⟩, realises149⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact403, fact405, fact65, fact67, fact205, fact60, fact70, fact75, fact49, fact12, fact9, fact80, fact16, fact221, fact86, fact30, fact27, fact85, fact229, fact37, fact43, fact408, fact241, fact412, fact413, fact51, fact50, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false fact403) (dec_false fact405) (dec_true fact65) (dec_true fact67) (dec_false fact205) (dec_false fact60) (dec_false fact70) (dec_false fact75) (dec_false fact49) (dec_false fact12) (dec_false fact9) (dec_true fact80) (dec_true fact16) (dec_true fact221) (dec_false fact86) (dec_false fact30) (dec_false fact27) (dec_true fact85) (dec_false fact229) (dec_false fact37) (dec_false fact43) (dec_false fact408) (dec_false fact241) (dec_false fact412) (dec_false fact413) (dec_false fact51) (dec_false fact50) (dec_true fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact55, fact22⟩, realises151⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
