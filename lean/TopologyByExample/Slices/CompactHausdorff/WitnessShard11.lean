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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
private theorem fact0 : ¬(Finite (sp4)) :=
  have _h2 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h3 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact163 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact1 : ¬(Countable (sp4)) :=
  have _h6 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h7 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact156 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact2 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h10 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h11 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact142 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact3 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h14 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h15 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h18 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h19 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact171 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h22 : Nonempty (sp8) := inferInstance
  propLogic69 _ _ Shared02.fact155 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact6 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h25 : Nonempty (sp8) := inferInstance
  propLogic69 _ _ Shared02.fact158 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact7 : ¬(FirstCountableTopology (sp4)) :=
  have _h28 : Nonempty (sp8) := inferInstance
  propLogic69 _ _ Shared02.fact168 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact8 : ¬(TopologyByExample.CountablyTightSpace (sp8)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
private theorem fact9 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic141 _ _ _ _ _ _ _ Shared02.fact173 fact8 Shared02.fact166 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact10 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic12 _ _ fact9 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact11 : ¬(SequentialSpace (sp8)) := TopologyByExample.LongCircle.not_sequentialSpace
private theorem fact12 : ¬(SequentialSpace (sp4)) :=
  have _h35 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h36 : Nonempty (sp8) := inferInstance
  propLogic142 _ _ _ fact11 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact13 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h39 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h40 : Nonempty (sp8) := inferInstance
  propLogic142 _ _ _ fact8 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact14 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact15 : SeqCompactSpace (sp8) :=
  propLogic95 _ _ fact14 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact16 : SeqCompactSpace (sp4) :=
  propLogic140 _ _ _ Shared02.fact157 fact15 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact17 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h47 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h48 : Nonempty (sp8) := inferInstance
  propLogic96 _ _ _ Shared02.fact166 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact18 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact19 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h54 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h53 : T2Space TopologyByExample.OpenLongRay := propLogic7 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact18 h54
    exact h53
private theorem fact20 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact21 : T2Space (sp8) :=
  propLogic92 _ _ _ fact19 fact20 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact22 : T2Space (sp4) :=
  propLogic140 _ _ _ Shared02.fact140 fact21 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact23 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic41 _ _ _ fact22 fact16 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact24 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h59 : Nonempty (sp8) := inferInstance
  propLogic69 _ _ Shared02.fact172 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact25 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact26 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic69 _ _ fact25 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact27 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h64 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h65 : Nonempty (sp8) := inferInstance
  propLogic142 _ _ _ fact26 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact28 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact29 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic69 _ _ fact28 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact30 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic174 _ _ _ _ _ _ _ _ _ Shared02.fact139 Shared02.fact173 Shared02.fact163 fact29 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact31 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h72 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h73 : Nonempty (sp8) := inferInstance
  propLogic143 _ _ _ Shared02.fact169 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact32 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
private theorem fact33 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem fact35 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic19 _ _ _ fact32 fact34 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact36 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic139 _ _ fact35 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
private theorem fact37 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h82 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h83 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact36 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact38 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact39 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact40 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact28 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ fact41 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h94 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h95 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact42 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact44 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h98 : Nonempty (sp8) := inferInstance
  propLogic69 _ _ Shared02.fact165 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact45 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h101 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h102 : Nonempty (sp8) := inferInstance
  propLogic143 _ _ _ Shared02.fact167 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact46 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h105 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h106 : Nonempty (sp8) := inferInstance
  propLogic162 _ _ _ _ _ Shared02.fact139 Shared02.fact170 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact47 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h109 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h110 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact162 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact48 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic12 _ _ fact11 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp8)))
private theorem fact49 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic12 _ _ fact48 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact50 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp8)))
private theorem fact51 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h119 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h120 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact50 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact52 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h123 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h124 : Nonempty (sp8) := inferInstance
  propLogic94 _ _ _ fact49 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact53 : ¬(PreconnectedSpace (sp4)) :=
  have _h127 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h128 : Nonempty (sp8) := inferInstance
  propLogic89 _ _ _ Shared02.fact151 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact54 : CompactSpace (sp8) :=
  propLogic91 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : CompactSpace (sp4) :=
  propLogic140 _ _ _ Shared02.fact139 fact54 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact56 : ¬(Finite (sp7)) :=
  propLogic89 _ _ _ Shared00.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact57 : ¬(Countable (sp7)) :=
  propLogic89 _ _ _ Shared00.fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact58 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
private theorem fact59 : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic1 _ _ fact58 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem fact60 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic136 _ _ fact59 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)))
private theorem fact61 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ Shared00.fact66 fact60 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact62 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic20 _ _ _ _ fact54 fact21 fact60 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp8)) (h3 := h3))
private theorem fact63 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic90 _ _ _ Shared00.fact108 fact62 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact74 («conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact65 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact66 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic139 _ _ fact66 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic94 _ _ _ fact67 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact69 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic139 _ _ fact65 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact70 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ fact69 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact71 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact73 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ fact72 fact25 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(FirstCountableTopology (sp8)) :=
  propLogic93 _ _ _ fact71 fact73 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact75 : ¬(FirstCountableTopology (sp7)) :=
  propLogic94 _ _ _ fact74 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact76 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic94 _ _ _ fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact77 : ¬(SequentialSpace (sp7)) :=
  propLogic94 _ _ _ fact11 («conditional_rule.sum-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact78 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic94 _ _ _ fact8 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact79 : TopologyByExample.RadialSpace (sp8) := TopologyByExample.CompactHausdorff.longCircle_radial
private theorem fact80 : TopologyByExample.RadialSpace (sp7) :=
  propLogic90 _ _ _ Shared00.fact105 fact79 («conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact81 : SeqCompactSpace (sp7) :=
  propLogic90 _ _ _ Shared00.fact107 fact15 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact82 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic96 _ _ _ Shared00.fact99 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h184 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h183 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact18 h184
    exact h183
private theorem fact84 : CompletelyNormalSpace (sp8) :=
  propLogic98 _ _ _ _ fact83 fact19 fact20 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact85 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (sp8)))
private theorem fact86 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic97 _ _ _ Shared00.fact71 fact85 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact87 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact73 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact88 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact100 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact89 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact68 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact90 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact76 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact106 («conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact109 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact93 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic89 _ _ _ Shared00.fact92 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact95 («conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact95 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared00.fact67 fact54 Shared00.fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact96 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact85 («conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact97 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact86 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact98 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic89 _ _ _ Shared00.fact75 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact99 : ¬(PreconnectedSpace (sp7)) :=
  have _h213 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h214 : Nonempty (sp8) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact100 : CompactSpace (sp7) :=
  propLogic90 _ _ _ Shared00.fact67 fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact101 : T2Space (sp7) :=
  propLogic90 _ _ _ Shared00.fact87 fact21 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact102 : ¬(Finite (sp5)) :=
  propLogic89 _ _ _ Shared02.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact103 : ¬(Countable (sp5)) :=
  propLogic89 _ _ _ Shared02.fact156 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact104 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared02.fact142 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact105 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact106 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact107 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact155 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact108 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared02.fact158 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact109 : ¬(FirstCountableTopology (sp5)) :=
  propLogic89 _ _ _ Shared02.fact168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact110 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic94 _ _ _ fact48 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact111 : ¬(SequentialSpace (sp5)) :=
  propLogic94 _ _ _ fact11 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact112 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic94 _ _ _ fact8 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact113 : TopologyByExample.RadialSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact154 fact79 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact114 : SeqCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact157 fact15 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact115 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic96 _ _ _ Shared02.fact166 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact116 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic97 _ _ _ Shared02.fact152 fact85 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact117 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact172 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact118 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic94 _ _ _ fact26 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact119 : CompletelyNormalSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact144 fact84 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact120 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact169 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact121 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic94 _ _ _ fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact122 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic94 _ _ _ fact42 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact123 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic89 _ _ _ Shared02.fact165 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact124 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact167 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact125 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared02.fact139 fact54 Shared02.fact170 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact126 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact162 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact127 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic94 _ _ _ fact50 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact128 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic94 _ _ _ fact49 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact129 : ¬(PreconnectedSpace (sp5)) :=
  have _h275 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h276 : Nonempty (sp8) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact130 : CompactSpace (sp5) :=
  propLogic90 _ _ _ Shared02.fact139 fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact131 : T2Space (sp5) :=
  propLogic90 _ _ _ Shared02.fact140 fact21 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact132 : ¬(Finite (sp6)) :=
  propLogic63 _ _ _ Shared01.fact106 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact133 : ¬(Countable (sp6)) :=
  propLogic63 _ _ _ Shared01.fact95 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact134 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ Shared01.fact84 Shared00.fact144 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact135 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic65 _ _ _ Shared01.fact119 Shared00.fact180 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact136 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact97 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact137 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact111 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact138 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared01.fact98 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact139 : ¬(FirstCountableTopology (sp6)) :=
  propLogic63 _ _ _ Shared01.fact96 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact140 : FrechetUrysohnSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact100 Shared00.fact155 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact141 : SequentialSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact101 Shared00.fact156 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact142 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact102 Shared00.fact157 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact143 : TopologyByExample.RadialSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact115 Shared00.fact175 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact144 : SeqCompactSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact91 Shared00.fact179 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact145 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic72 _ _ _ Shared01.fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact146 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic68 _ _ _ Shared01.fact92 Shared00.fact150 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact147 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact114 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact148 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact99 Shared00.fact165 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact149 : CompletelyNormalSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact87 Shared00.fact148 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact150 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact112 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic61 _ _ _ Shared00.fact177 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact152 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ Shared00.fact176 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact153 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic63 _ _ _ Shared01.fact108 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact154 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact110 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact155 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared01.fact86 Shared00.fact146 Shared01.fact113 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact156 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact105 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact157 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic61 _ _ _ Shared00.fact160 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact158 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic61 _ _ _ Shared00.fact153 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact159 : ¬(PreconnectedSpace (sp6)) :=
  have _h337 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h338 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact160 : CompactSpace (sp6) :=
  propLogic65 _ _ _ Shared01.fact86 Shared00.fact146 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact161 : T2Space (sp6) :=
  propLogic65 _ _ _ Shared01.fact90 Shared00.fact161 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact162 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
private theorem fact163 : ¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 _ _ Shared01.fact160 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact164 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic55 _ _ _ _ Shared01.fact154 Shared01.fact157 Shared01.fact164 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3))
private theorem fact165 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic5 _ _ _ _ Shared01.fact154 Shared01.fact157 fact164 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact166 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic0 _ _ fact165 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact167 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic22 _ _ _ Shared01.fact154 fact162 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact168 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic33 _ _ _ Shared01.fact158 fact167 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact169 : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic7 _ _ Shared01.fact154 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact170 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic175 _ _ _ _ _ Shared01.fact154 Shared01.fact157 Shared01.fact155 Shared01.fact164 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem fact171 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic22 _ _ _ fact169 fact170 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact172 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic175 _ _ _ _ _ Shared01.fact154 Shared01.fact157 Shared01.fact155 Shared01.fact164 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem fact173 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic35 _ _ _ _ Shared01.fact154 Shared01.fact157 fact170 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact174 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic7 _ _ Shared01.fact156 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact175 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic31 _ _ _ _ _ fact174 Shared01.fact154 Shared01.fact157 fact162 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
private theorem fact176 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic16 _ _ _ fact169 fact165 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact177 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic13 _ _ _ _ Shared01.fact154 Shared01.fact157 fact168 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact178 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic32 _ _ fact175 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact179 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 _ _ Shared01.fact160 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact180 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic22 _ _ _ Shared01.fact155 Shared01.fact160 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := by
  have h381 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.MeasureAlgebraTwoToC.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
  have h380 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := propLogic22 (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) fact169 fact170 h381
  exact h380
private theorem fact182 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic52 _ _ _ fact162 Shared01.fact159 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem fact183 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic22 _ _ _ Shared01.fact155 fact166 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem fact184 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic12 _ _ fact168 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact185 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic8 _ _ _ Shared01.fact162 fact167 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact186 : ¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic12 _ _ Shared00.fact196 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic22 _ _ _ Shared00.fact193 Shared00.fact196 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
private theorem fact188 : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic7 _ _ Shared00.fact183 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := by
  have h397 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.MeasureAlgebraStoneSpace.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
  have h394 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := propLogic22 (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) fact188 Shared00.fact205 h397
  exact h394
private theorem fact190 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic8 _ _ _ Shared00.fact209 Shared00.fact190 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact191 : T1Space (sp8) :=
  propLogic136 _ _ fact71 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact192 : TopologyByExample.HasClosedPoint (sp8) :=
  have _h405 : Nonempty (sp8) := inferInstance
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (sp8)))
private theorem fact193 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic91 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact194 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact195 : ¬(SecondCountableTopology (sp8)) :=
  propLogic69 _ _ fact194 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact196 : ¬(SecondCountableTopology (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact195 («conditional_rule.wedge-second-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact197 : ¬(Finite (sp1)) :=
  propLogic12 _ _ fact196 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact198 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact67 («conditional_rule.wedge-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact199 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact198 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact200 : ¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  propLogic88 _ _ Shared02.fact142 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact201 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic119 _ _ _ _ _ fact192 fact193 fact200 («conditional_rule.wedge-cardinality-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact202 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic88 _ _ Shared02.fact141 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact203 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic176 _ _ _ _ _ fact192 fact193 fact202 («conditional_rule.wedge-weight-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact204 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic12 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact204 («conditional_rule.wedge-metrizable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact206 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic115 _ _ _ _ _ fact192 fact193 fact69 («conditional_rule.wedge-countable-chain-condition» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact207 : ¬(FirstCountableTopology (sp1)) :=
  propLogic115 _ _ _ _ _ fact192 fact193 fact74 («conditional_rule.wedge-first-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact208 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact192 fact193 fact48 («conditional_rule.wedge-frechet-urysohn» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact209 : ¬(SequentialSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact11 («conditional_rule.wedge-sequential» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact210 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact192 fact193 fact8 («conditional_rule.wedge-countable-tightness» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact211 : TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic78 _ _ Shared02.fact138 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact212 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact213 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact212 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact214 : TopologyByExample.RadialSpace (sp1) :=
  propLogic114 _ _ _ _ _ fact192 fact193 fact79 fact213 («conditional_rule.wedge-radial» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact215 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic78 _ _ Shared02.fact157 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact216 : SeqCompactSpace (sp1) :=
  propLogic114 _ _ _ _ _ fact192 fact193 fact15 fact215 («conditional_rule.wedge-sequentially-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact217 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
private theorem fact218 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic44 _ _ _ fact217 fact34 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact219 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic24 _ _ _ fact71 fact218 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem fact220 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
private theorem fact221 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic116 _ _ _ _ _ fact192 fact193 fact220 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact222 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic88 _ _ Shared02.fact152 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact223 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic117 _ _ _ _ _ fact192 fact193 fact85 fact222 («conditional_rule.wedge-contains-beta-nat» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact224 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact29 («conditional_rule.wedge-perfectly-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact225 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact26 («conditional_rule.wedge-hereditarily-paracompact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact226 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) :=
  propLogic69 _ _ Shared02.fact172 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact227 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic119 _ _ _ _ _ fact192 fact193 fact226 («conditional_rule.wedge-completely-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact228 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp8)))
private theorem fact229 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact228 («conditional_rule.wedge-hereditarily-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact230 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact36 («conditional_rule.wedge-scattered» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact42 («conditional_rule.wedge-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact232 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ Shared02.fact140 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact233 : T2Space (sp1) :=
  propLogic114 _ _ _ _ _ fact192 fact193 fact21 fact232 («conditional_rule.wedge-t2» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact234 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact39 fact34 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact235 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact236 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic69 _ _ fact235 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
private theorem fact237 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic112 _ _ _ _ _ fact192 fact193 fact236 («conditional_rule.wedge-totally-separated» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact238 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic21 _ _ _ fact233 fact237 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact239 : CompletelyRegularSpace (sp8) :=
  propLogic148 _ _ _ _ fact19 fact20 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact240 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic9 _ _ _ _ fact239 fact21 fact220 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp8)))
private theorem fact241 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic118 _ _ _ _ _ fact192 fact193 fact240 («conditional_rule.wedge-f-space-reflection» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h504 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h503 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact227 h504
  exact h503
private theorem fact243 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact244 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact192 fact193 fact50 («conditional_rule.wedge-eberlein-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact245 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic115 _ _ _ _ _ fact192 fact193 fact49 («conditional_rule.wedge-corson-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact246 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact247 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact246 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact248 : PreconnectedSpace (sp8) :=
  propLogic147 _ _ _ fact247 fact39 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact249 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact250 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact251 : PreconnectedSpace (sp1) :=
  propLogic113 _ _ _ _ _ fact192 fact193 fact248 fact250 («conditional_rule.wedge-connected» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact252 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  have _h523 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic7 _ _ Shared02.fact139 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact253 : CompactSpace (sp1) :=
  propLogic113 _ _ _ _ _ fact192 fact193 fact54 fact252 («conditional_rule.wedge-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact254 : ¬(SecondCountableTopology (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact93 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact255 : ¬(Finite (sp2)) :=
  propLogic12 _ _ fact254 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact256 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic103 _ _ _ _ _ Shared00.fact97 fact192 fact67 («conditional_rule.wedge-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact257 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact256 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact258 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic111 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact66 fact60 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact259 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact108 fact62 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact260 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact74 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact261 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact192 fact69 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact262 : ¬(FirstCountableTopology (sp2)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact192 fact74 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact263 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact192 fact48 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact264 : ¬(SequentialSpace (sp2)) :=
  propLogic103 _ _ _ _ _ Shared00.fact97 fact192 fact11 («conditional_rule.wedge-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact265 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic106 _ _ _ _ _ Shared00.fact97 fact192 fact8 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact266 : TopologyByExample.RadialSpace (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact105 fact79 («conditional_rule.wedge-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact267 : SeqCompactSpace (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact107 fact15 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact268 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic177 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact99 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact269 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic109 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact71 fact85 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact270 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact73 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact271 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact100 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact272 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic104 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact68 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact273 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact76 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact274 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact106 («conditional_rule.wedge-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact109 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact276 : T2Space (sp2) :=
  propLogic105 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact87 fact21 («conditional_rule.wedge-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact277 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic16 _ _ _ Shared00.fact70 Shared00.fact84 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact278 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
private theorem fact279 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic107 _ _ _ _ _ Shared00.fact97 fact192 fact278 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact280 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic21 _ _ _ fact276 fact279 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact281 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic178 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact95 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h583 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * - 
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h582 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact272 h583
  exact h582
private theorem fact283 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact284 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic104 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact86 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact285 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic104 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact75 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact286 : PreconnectedSpace (sp2) :=
  propLogic111 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact70 fact248 («conditional_rule.wedge-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact287 : CompactSpace (sp2) :=
  propLogic111 _ _ _ _ _ Shared00.fact97 fact192 Shared00.fact67 fact54 («conditional_rule.wedge-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact288 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic12 _ _ Shared00.fact196 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact289 : ¬(SecondCountableTopology (sp3)) :=
  propLogic77 _ _ fact288 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact290 : ¬(Finite (sp3)) :=
  propLogic12 _ _ fact289 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact291 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact196 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact292 : ¬(Countable (sp3)) :=
  propLogic12 _ _ fact291 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact293 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic88 _ _ Shared00.fact187 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact294 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic78 _ _ Shared00.fact195 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact295 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic77 _ _ Shared00.fact198 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact296 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic78 _ _ Shared00.fact193 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact297 : ¬(FirstCountableTopology (sp3)) :=
  propLogic88 _ _ Shared00.fact200 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact298 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic77 _ _ Shared00.fact191 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact299 : ¬(SequentialSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact207 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact300 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic150 _ _ _ _ Shared00.fact183 Shared00.fact184 Shared00.fact194 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact301 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic77 _ _ Shared00.fact194 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact302 : ¬(SeqCompactSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact205 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact303 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h625 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic91 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact304 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic78 _ _ Shared00.fact186 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact305 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact204 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact306 : T2Space (sp3) :=
  propLogic7 _ _ Shared00.fact184 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact307 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic77 _ _ Shared00.fact188 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact308 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic4 _ _ _ fact306 fact307 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact309 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact203 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h640 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic71 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h643 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic71 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact312 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h647 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic71 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact313 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic12 _ _ fact312 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact314 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic77 _ _ Shared00.fact185 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact315 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic8 _ _ _ fact294 fact291 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (sp3)))
private theorem fact316 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact199 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact317 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic88 _ _ Shared00.fact192 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact318 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact319 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact320 : CompactSpace (sp3) :=
  have _h663 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  propLogic7 _ _ Shared00.fact183 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact321 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic91 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
private theorem fact322 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic91 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact323 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic77 _ _ Shared02.fact76 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact324 : ¬(SecondCountableTopology (sp0)) :=
  propLogic107 _ _ _ _ _ fact321 fact322 fact323 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact325 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact324 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact326 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact156 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact327 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact321 fact322 fact326 («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact328 : ¬(Countable (sp0)) :=
  propLogic12 _ _ fact327 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact329 : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) ≤ Cardinal.continuum) :=
  propLogic104 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact149 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact330 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic106 _ _ _ _ _ fact321 fact322 fact329 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact331 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact148 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact332 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic103 _ _ _ _ _ fact321 fact322 fact331 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact333 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic77 _ _ Shared02.fact77 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact334 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact321 fact322 fact333 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact335 : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic104 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact158 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact336 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic106 _ _ _ _ _ fact321 fact322 fact335 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact337 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic104 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact170 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact338 : ¬(FirstCountableTopology (sp0)) :=
  propLogic106 _ _ _ _ _ fact321 fact322 fact337 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact339 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic106 _ _ _ _ _ Shared03.fact172 fact192 fact48 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact340 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic106 _ _ _ _ _ fact321 fact322 fact339 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact341 : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic103 _ _ _ _ _ Shared03.fact172 fact192 fact11 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact342 : ¬(SequentialSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact321 fact322 fact341 («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact343 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic106 _ _ _ _ _ Shared03.fact172 fact192 fact8 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact344 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic106 _ _ _ _ _ fact321 fact322 fact343 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact345 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact85 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact346 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic7 _ _ fact345 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact347 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic7 _ _ fact346 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact348 : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic105 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact155 fact79 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact349 : TopologyByExample.RadialSpace (sp0) :=
  propLogic105 _ _ _ _ _ fact321 fact322 fact347 fact348 («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact350 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact107 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact351 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic105 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact183 fact15 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact352 : SeqCompactSpace (sp0) :=
  propLogic105 _ _ _ _ _ fact321 fact322 fact350 fact351 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact353 : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact323 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact354 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic45 _ _ _ fact350 fact353 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h2 := h2))
private theorem fact355 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic177 _ _ _ _ _ fact321 fact322 fact354 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact356 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic88 _ _ Shared02.fact74 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
private theorem fact357 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic109 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact153 fact85 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact358 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic109 _ _ _ _ _ fact321 fact322 fact356 fact357 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact359 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact180 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact360 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact321 fact322 fact359 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact361 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic103 _ _ _ _ _ Shared03.fact172 fact192 fact26 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact362 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact321 fact322 fact361 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact363 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact104 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
private theorem fact364 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact365 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic111 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact151 fact84 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact366 : CompletelyNormalSpace (sp0) :=
  propLogic111 _ _ _ _ _ fact321 fact322 fact364 fact365 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact367 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic107 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact175 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact368 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic103 _ _ _ _ _ fact321 fact322 fact367 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact369 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact100 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
private theorem fact370 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic78 _ _ Shared02.fact83 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact371 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic140 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact372 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic7 _ _ Shared02.fact89 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact373 : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic21 _ _ _ fact345 fact323 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact374 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic25 _ _ _ _ _ fact371 fact372 fact345 fact373 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact321 fact322 fact374 («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact376 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact377 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact378 : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact323 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact379 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic16 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact321 fact322 fact379 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact381 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic105 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact147 fact21 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact382 : T2Space (sp0) :=
  propLogic105 _ _ _ _ _ fact321 fact322 fact372 fact381 («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact383 : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact384 : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic16 _ _ _ fact377 fact383 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact385 : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact386 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact321 fact322 fact385 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact387 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic21 _ _ _ fact382 fact386 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact388 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic23 _ _ _ _ _ fact371 fact372 fact353 fact356 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h4 := h4))
private theorem fact389 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic178 _ _ _ _ _ fact321 fact322 fact388 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact390 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic111 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact152 fact248 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact391 : PreconnectedSpace (sp0) :=
  propLogic111 _ _ _ _ _ fact321 fact322 fact377 fact390 («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact392 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic77 _ _ Shared02.fact102 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact393 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic107 _ _ _ _ _ fact321 fact322 fact392 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h812 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h803 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic22 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) fact391 fact393 h812
  exact h803
private theorem fact395 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact396 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic88 _ _ Shared02.fact87 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact397 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic104 _ _ _ _ _ fact321 fact322 fact396 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact398 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic88 _ _ Shared02.fact78 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact399 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic104 _ _ _ _ _ fact321 fact322 fact398 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact400 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic111 _ _ _ _ _ Shared03.fact172 fact192 Shared03.fact146 fact54 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact401 : CompactSpace (sp0) :=
  propLogic111 _ _ _ _ _ fact321 fact322 fact371 fact400 («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact402 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact403 : ¬(Finite (sp8)) :=
  propLogic139 _ _ fact402 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact404 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact66 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact405 : ¬(Countable (sp8)) :=
  propLogic139 _ _ fact404 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact406 : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact407 : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ fact39 fact406 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact408 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic69 _ _ fact407 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact409 : TopologyByExample.ArcConnectedSpace (sp8) := TopologyByExample.LongCircle.arcConnectedSpace
private theorem fact410 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic7 _ _ fact409 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (sp8)))
private theorem fact411 : ¬(LocallyPathConnectedSpace (sp8)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h844 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp8)) → (LocallyPathConnectedSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp8) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp8))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp8))
  have h841 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic8 (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (LocallyPathConnectedSpace (sp8)) (TopologyByExample.PathPreconnectedSpace (sp8)) fact410 fact411 h844
  exact h841
private theorem fact413 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp8)))
-- 0000000000001100000000000000: product(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact10, fact12, fact13, fact9, fact16, fact17, fact23, fact24, fact27, fact30, fact31, fact37, fact43, fact44, fact45, fact46, fact47, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (12288 : Nat).testBit i.val) :=
  Core.mk_realises 12288 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_false fact12) (dec_false fact13) (dec_false fact9) (dec_true fact16) (dec_true fact17) (dec_false fact23) (dec_false fact24) (dec_false fact27) (dec_false fact30) (dec_false fact31) (dec_false fact37) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact55, fact22⟩, realises0⟩
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact56, fact57, fact61, fact63, fact64, fact68, fact70, fact75, fact76, fact77, fact78, fact80, fact81, fact82, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false fact56) (dec_false fact57) (dec_true fact61) (dec_true fact63) (dec_false fact64) (dec_false fact68) (dec_false fact70) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact80) (dec_true fact81) (dec_true fact82) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact100, fact101⟩, realises9⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact130, fact131⟩, realises22⟩
-- 0011000011111100110000000000: sum(fort-uncountable, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212748 : Nat).testBit i.val) :=
  Core.mk_realises 212748 (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_true fact141) (dec_true fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212748 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact160, fact161⟩, realises26⟩
-- 0000001000000010000011100000: measure-algebra-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) := ⟨fact162, fact163, fact164, Shared01.fact164, fact166, Shared01.fact160, Shared01.fact155, fact165, fact168, fact171, fact172, fact173, fact170, Shared01.fact159, fact175, fact176, fact177, fact178, fact179, fact180, Shared01.fact165, Shared01.fact156, fact174, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.MeasureAlgebraTwoToC.Space) = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  Core.mk_realises 7356480 (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false Shared01.fact164) (dec_false fact166) (dec_false Shared01.fact160) (dec_true Shared01.fact155) (dec_false fact165) (dec_false fact168) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact170) (dec_false Shared01.fact159) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true Shared01.fact165) (dec_true Shared01.fact156) (dec_true fact174) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraTwoToC.Space), inferInstance, ⟨Shared01.fact154, Shared01.fact157⟩, realises77⟩
-- 0001001000000010000011100000: measure-algebra-stone-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) := ⟨Shared00.fact185, fact186, Shared00.fact187, Shared00.fact195, Shared00.fact198, Shared00.fact196, Shared00.fact193, Shared00.fact200, Shared00.fact191, Shared00.fact207, Shared00.fact194, Shared00.fact206, Shared00.fact205, Shared00.fact201, Shared00.fact186, Shared00.fact204, Shared00.fact202, Shared00.fact188, Shared00.fact203, fact187, Shared00.fact211, Shared00.fact181, Shared00.fact182, fact189, Shared00.fact197, Shared00.fact199, Shared00.fact192, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.MeasureAlgebraStoneSpace.Space) = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  Core.mk_realises 7356488 (dec_false Shared00.fact185) (dec_false fact186) (dec_false Shared00.fact187) (dec_true Shared00.fact195) (dec_false Shared00.fact198) (dec_false Shared00.fact196) (dec_true Shared00.fact193) (dec_false Shared00.fact200) (dec_false Shared00.fact191) (dec_false Shared00.fact207) (dec_false Shared00.fact194) (dec_false Shared00.fact206) (dec_false Shared00.fact205) (dec_false Shared00.fact201) (dec_true Shared00.fact186) (dec_false Shared00.fact204) (dec_false Shared00.fact202) (dec_false Shared00.fact188) (dec_false Shared00.fact203) (dec_false fact187) (dec_true Shared00.fact211) (dec_true Shared00.fact181) (dec_true Shared00.fact182) (dec_false fact189) (dec_false Shared00.fact197) (dec_false Shared00.fact199) (dec_false Shared00.fact192) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraStoneSpace.Space), inferInstance, ⟨Shared00.fact183, Shared00.fact184⟩, realises78⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact197, fact199, fact201, fact203, fact205, fact198, fact206, fact207, fact208, fact209, fact210, fact214, fact216, fact221, fact223, fact224, fact225, fact227, fact229, fact230, fact231, fact238, fact241, fact242, fact243, fact244, fact245, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact198) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact214) (dec_true fact216) (dec_true fact221) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact238) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact253, fact233⟩, realises136⟩
-- 0011000000011100000000000001: wedge(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact255, fact257, fact258, fact259, fact260, fact256, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact280, fact281, fact282, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  Core.mk_realises 134232076 (dec_false fact255) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact256) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_true fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact287, fact276⟩, realises138⟩
-- 0001001000000110000000000001: uniform-cone(measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) := ⟨fact290, fact292, fact293, fact294, fact295, fact291, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact308, fact307, fact309, fact310, fact311, fact313, fact312, fact314, fact315, fact316, fact317, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  Core.mk_realises 134242376 (dec_false fact290) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact291) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_true fact304) (dec_false fact305) (dec_false fact308) (dec_false fact307) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact313) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact320, fact306⟩, realises147⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact325, fact328, fact330, fact332, fact334, fact327, fact336, fact338, fact340, fact342, fact344, fact349, fact352, fact355, fact358, fact360, fact362, fact366, fact368, fact375, fact380, fact387, fact389, fact394, fact395, fact397, fact399, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false fact325) (dec_false fact328) (dec_false fact330) (dec_false fact332) (dec_false fact334) (dec_false fact327) (dec_false fact336) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_true fact349) (dec_true fact352) (dec_true fact355) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_true fact366) (dec_false fact368) (dec_false fact375) (dec_false fact380) (dec_false fact387) (dec_false fact389) (dec_false fact394) (dec_false fact395) (dec_false fact397) (dec_false fact399) (dec_true fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨fact401, fact382⟩, realises149⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact403, fact405, fact60, fact62, fact204, fact67, fact69, fact74, fact48, fact11, fact8, fact79, fact15, fact220, fact85, fact29, fact26, fact84, fact228, fact36, fact42, fact408, fact240, fact412, fact413, fact50, fact49, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false fact403) (dec_false fact405) (dec_true fact60) (dec_true fact62) (dec_false fact204) (dec_false fact67) (dec_false fact69) (dec_false fact74) (dec_false fact48) (dec_false fact11) (dec_false fact8) (dec_true fact79) (dec_true fact15) (dec_true fact220) (dec_false fact85) (dec_false fact29) (dec_false fact26) (dec_true fact84) (dec_false fact228) (dec_false fact36) (dec_false fact42) (dec_false fact408) (dec_false fact240) (dec_false fact412) (dec_false fact413) (dec_false fact50) (dec_false fact49) (dec_true fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact54, fact21⟩, realises151⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
