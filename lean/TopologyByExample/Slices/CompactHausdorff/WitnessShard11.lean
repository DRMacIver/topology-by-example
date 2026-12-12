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
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesProperties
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty (sp8) := by
  have h4 : Nonempty (sp8) := inferInstance
  exact h4
private theorem fact2 : ¬(Finite (sp4)) :=
  have _h3 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h5 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared00.fact157 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact3 : ¬(Countable (sp4)) :=
  have _h8 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h9 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared02.fact227 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact4 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h12 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h13 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared02.fact217 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact5 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h16 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h17 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared02.fact216 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact6 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h20 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h21 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared02.fact267 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h24 : Nonempty (sp8) := condition1
  propLogic10 _ _ Shared02.fact263 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact8 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h27 : Nonempty (sp8) := condition1
  propLogic10 _ _ Shared02.fact257 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact9 : ¬(FirstCountableTopology (sp4)) :=
  have _h30 : Nonempty (sp8) := condition1
  propLogic10 _ _ Shared02.fact228 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact10 : ¬(SequentialSpace (sp8)) := TopologyByExample.LongCircle.not_sequentialSpace
private theorem fact11 : ¬(SequentialSpace (sp4)) :=
  have _h34 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h35 : Nonempty (sp8) := condition1
  propLogic80 _ _ _ fact10 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact12 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp4)))
private theorem fact13 : ¬(TopologyByExample.CountablyTightSpace (sp8)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
private theorem fact14 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h39 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h40 : Nonempty (sp8) := condition1
  propLogic80 _ _ _ fact13 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact15 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic164 _ _ _ _ _ _ _ Shared00.fact160 fact13 Shared00.fact161 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact16 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact17 : SeqCompactSpace (sp8) :=
  propLogic95 _ _ fact16 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact18 : SeqCompactSpace (sp4) :=
  propLogic77 _ _ _ Shared02.fact279 fact17 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact19 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h49 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h50 : Nonempty (sp8) := condition1
  propLogic119 _ _ _ Shared00.fact161 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact20 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h56 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h55 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact20 h56
    exact h55
private theorem fact22 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact23 : T2Space (sp8) :=
  propLogic61 _ _ _ fact21 fact22 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact24 : T2Space (sp4) :=
  propLogic77 _ _ _ Shared02.fact215 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact25 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic63 _ _ _ fact24 fact18 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact26 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h61 : Nonempty (sp8) := condition1
  propLogic10 _ _ Shared02.fact229 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact27 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic10 _ _ fact27 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h66 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h67 : Nonempty (sp8) := condition1
  propLogic80 _ _ _ fact28 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact30 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact31 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic10 _ _ fact30 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact32 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic78 _ _ _ _ _ _ _ _ _ fact31 Shared00.fact160 Shared02.fact247 Shared00.fact153 («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact33 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h74 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h75 : Nonempty (sp8) := condition1
  propLogic165 _ _ _ Shared02.fact264 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact34 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
private theorem fact35 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
private theorem fact36 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
private theorem fact37 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic22 _ _ _ fact34 fact36 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact38 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic59 _ _ fact37 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h84 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h85 : Nonempty (sp8) := condition1
  propLogic76 _ _ _ fact38 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact40 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact41 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact30 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic27 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic10 _ _ fact43 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h96 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h97 : Nonempty (sp8) := condition1
  propLogic76 _ _ _ fact44 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact46 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h100 : Nonempty (sp8) := condition1
  propLogic10 _ _ Shared00.fact156 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact47 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h103 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h104 : Nonempty (sp8) := condition1
  propLogic165 _ _ _ Shared00.fact158 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact48 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h107 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h108 : Nonempty (sp8) := condition1
  propLogic171 _ _ _ _ _ Shared02.fact214 Shared02.fact268 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact49 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h111 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h112 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared02.fact266 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact50 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp8)))
private theorem fact51 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic9 _ _ fact50 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp8)))
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic8 _ _ fact51 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp8)))
private theorem fact53 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h121 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h122 : Nonempty (sp8) := condition1
  propLogic76 _ _ _ fact52 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact54 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h125 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h126 : Nonempty (sp8) := condition1
  propLogic76 _ _ _ fact51 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact55 : ¬(PreconnectedSpace (sp4)) :=
  have _h129 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h130 : Nonempty (sp8) := condition1
  propLogic82 _ _ _ Shared00.fact145 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact56 : CompactSpace (sp8) :=
  propLogic45 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : CompactSpace (sp4) :=
  propLogic77 _ _ _ Shared02.fact214 fact56 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact58 : ¬(Finite (sp7)) :=
  propLogic82 _ _ _ Shared02.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact59 : ¬(Countable (sp7)) :=
  propLogic82 _ _ _ Shared02.fact89 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact60 : Cardinal.mk TopologyByExample.OpenLongRay = Cardinal.continuum := TopologyByExample.LongSpaceCardinalities.openLongRay
private theorem fact61 : Cardinal.mk TopologyByExample.OpenLongRay ≤ Cardinal.continuum :=
  propLogic0 _ _ fact60 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
private theorem fact62 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic58 _ _ fact61 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic118 _ _ _ Shared02.fact78 fact62 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact64 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenLongRay :=
  propLogic23 _ _ _ fact16 fact61 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem fact65 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic62 _ _ _ _ fact22 fact21 fact64 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic118 _ _ _ Shared02.fact117 fact65 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact86 («conditional_rule.sum-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact68 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact69 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact68 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact70 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic59 _ _ fact69 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic76 _ _ _ fact70 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact72 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic59 _ _ fact68 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ fact72 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact74 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact76 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact75 fact27 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact77 : ¬(FirstCountableTopology (sp8)) :=
  propLogic60 _ _ _ fact74 fact76 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp7)) :=
  propLogic76 _ _ _ fact77 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact79 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic76 _ _ _ fact50 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact80 : ¬(SequentialSpace (sp7)) :=
  propLogic76 _ _ _ fact10 («conditional_rule.sum-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact81 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic76 _ _ _ fact13 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact82 : TopologyByExample.RadialSpace (sp8) := TopologyByExample.CompactHausdorff.longCircle_radial
private theorem fact83 : TopologyByExample.RadialSpace (sp7) :=
  propLogic118 _ _ _ Shared02.fact114 fact82 («conditional_rule.sum-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact84 : SeqCompactSpace (sp7) :=
  propLogic118 _ _ _ Shared02.fact116 fact17 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact85 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic119 _ _ _ Shared02.fact108 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h188 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h187 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact20 h188
    exact h187
private theorem fact87 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.OpenLongRay) :=
  propLogic5 _ _ fact86 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact88 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic10 _ _ fact87 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact89 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic120 _ _ _ Shared02.fact83 fact88 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact90 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact85 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact91 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact109 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact92 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact80 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact93 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact88 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact115 («conditional_rule.sum-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact96 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic82 _ _ _ Shared02.fact101 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact97 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact104 («conditional_rule.sum-f-space» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact98 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact79 fact56 Shared02.fact110 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact99 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact97 («conditional_rule.sum-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact100 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact98 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact101 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic82 _ _ _ Shared02.fact87 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty TopologyByExample.Helly.Space := by
  have h217 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h217
private theorem fact103 : ¬(PreconnectedSpace (sp7)) :=
  have _h218 : Nonempty TopologyByExample.Helly.Space := condition102
  have _h219 : Nonempty (sp8) := condition1
  propLogic68 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact104 : CompactSpace (sp7) :=
  propLogic118 _ _ _ Shared02.fact79 fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact105 : T2Space (sp7) :=
  propLogic118 _ _ _ Shared02.fact99 fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact106 : ¬(Finite (sp5)) :=
  propLogic82 _ _ _ Shared00.fact157 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact107 : ¬(Countable (sp5)) :=
  propLogic82 _ _ _ Shared02.fact227 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact108 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic82 _ _ _ Shared02.fact217 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact109 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic82 _ _ _ Shared02.fact216 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic82 _ _ _ Shared02.fact267 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact111 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic82 _ _ _ Shared02.fact263 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact112 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared02.fact257 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact113 : ¬(FirstCountableTopology (sp5)) :=
  propLogic82 _ _ _ Shared02.fact228 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact114 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic76 _ _ _ fact50 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact115 : ¬(SequentialSpace (sp5)) :=
  propLogic76 _ _ _ fact10 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact116 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic76 _ _ _ fact13 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact117 : TopologyByExample.RadialSpace (sp5) :=
  propLogic118 _ _ _ Shared00.fact167 fact82 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact118 : SeqCompactSpace (sp5) :=
  propLogic118 _ _ _ Shared02.fact279 fact17 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact119 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic119 _ _ _ Shared00.fact161 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact120 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic120 _ _ _ Shared02.fact343 fact88 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact121 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic82 _ _ _ Shared02.fact229 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact122 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic76 _ _ _ fact28 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact123 : CompletelyNormalSpace (sp8) :=
  propLogic93 _ _ _ _ fact86 fact21 fact22 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact124 : CompletelyNormalSpace (sp5) :=
  propLogic118 _ _ _ Shared02.fact342 fact123 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact125 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic82 _ _ _ Shared02.fact264 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact126 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic76 _ _ _ fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic76 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact128 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic82 _ _ _ Shared00.fact156 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact158 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact130 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact214 fact56 Shared02.fact268 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact131 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic82 _ _ _ Shared02.fact266 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact132 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic76 _ _ _ fact52 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact133 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic76 _ _ _ fact51 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact134 : ¬(PreconnectedSpace (sp5)) :=
  have _h282 : Nonempty TopologyByExample.FortTwoToC.Space := condition0
  have _h283 : Nonempty (sp8) := condition1
  propLogic68 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact135 : CompactSpace (sp5) :=
  propLogic118 _ _ _ Shared02.fact214 fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact136 : T2Space (sp5) :=
  propLogic118 _ _ _ Shared02.fact215 fact23 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp8)))
private theorem fact137 : ¬(Finite (sp6)) :=
  propLogic98 _ _ _ Shared01.fact160 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact138 : ¬(Countable (sp6)) :=
  propLogic98 _ _ _ Shared01.fact150 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact139 : Cardinal.mk (sp6) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact289 Shared01.fact178 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact140 : TopologyByExample.WeightAtMostContinuum (sp6) :=
  propLogic100 _ _ _ Shared03.fact340 Shared01.fact211 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact141 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact158 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact142 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact324 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact143 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared03.fact314 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact144 : ¬(FirstCountableTopology (sp6)) :=
  propLogic98 _ _ _ Shared03.fact316 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact145 : FrechetUrysohnSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact303 Shared01.fact189 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact146 : SequentialSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact304 Shared01.fact190 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact147 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact305 Shared01.fact191 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact148 : TopologyByExample.RadialSpace (sp6) :=
  propLogic100 _ _ _ Shared01.fact173 Shared01.fact206 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact149 : SeqCompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact336 Shared01.fact210 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact150 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic105 _ _ _ Shared01.fact163 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact151 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic103 _ _ _ Shared01.fact148 Shared01.fact184 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact152 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact294 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact153 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic100 _ _ _ Shared01.fact165 Shared01.fact199 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact154 : CompletelyNormalSpace (sp6) :=
  propLogic100 _ _ _ Shared01.fact143 Shared01.fact182 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact155 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact325 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact156 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact208 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact207 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact158 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic98 _ _ _ Shared01.fact162 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact159 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact164 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact160 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared03.fact291 Shared01.fact180 Shared03.fact329 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact161 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic98 _ _ _ Shared01.fact159 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact162 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact194 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact163 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact186 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h344 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition165 : Nonempty TopologyByExample.LexicographicSquare := by
  have h346 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  exact h346
private theorem fact166 : ¬(PreconnectedSpace (sp6)) :=
  have _h345 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition164
  have _h347 : Nonempty TopologyByExample.LexicographicSquare := condition165
  propLogic68 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact167 : CompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact291 Shared01.fact180 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact168 : T2Space (sp6) :=
  propLogic100 _ _ _ Shared03.fact319 Shared01.fact195 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact169 : ¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ Shared02.fact203 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact170 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic44 _ _ _ _ Shared02.fact183 Shared02.fact184 Shared02.fact207 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact171 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic30 _ _ _ Shared02.fact184 Shared02.fact189 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact172 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic16 _ _ _ Shared02.fact187 Shared02.fact203 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
private theorem fact173 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic2 _ _ Shared02.fact190 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact174 : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic2 _ _ Shared02.fact183 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := by
  have h366 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.MeasureAlgebraTwoToC.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)
  have h363 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) := propLogic16 (CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) fact174 Shared02.fact207 h366
  exact h363
private theorem fact176 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic14 _ _ _ Shared02.fact209 Shared02.fact193 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact177 : ¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ Shared02.fact167 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact178 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic16 _ _ _ Shared02.fact164 Shared02.fact167 (fun _ h2 ↦ «conditional_rule.scattered-ccc-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
private theorem fact179 : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2 _ _ Shared02.fact154 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := by
  have h376 : (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) → (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.MeasureAlgebraStoneSpace.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)
  have h373 : ¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) := propLogic16 (CountablyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) (∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) fact179 Shared02.fact176 h376
  exact h373
private theorem fact181 : ¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic14 _ _ _ Shared02.fact180 Shared02.fact161 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty TopologyByExample.OpenLongRay := by
  have h383 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h383
private theorem fact183 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h384 : Nonempty TopologyByExample.OpenLongRay := condition182
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
private theorem fact184 : TopologyByExample.HasClosedPoint (sp8) :=
  propLogic193 _ _ fact183 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
private theorem fact185 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)) :=
  propLogic45 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact186 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact69 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact187 : ¬(SecondCountableTopology (sp8)) :=
  propLogic10 _ _ fact186 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact188 : ¬(SecondCountableTopology (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact187 («conditional_rule.wedge-second-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact189 : ¬(Finite (sp1)) :=
  propLogic9 _ _ fact188 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact190 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact69 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact191 : ¬(Countable (sp8)) :=
  propLogic59 _ _ fact190 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact192 : ¬(Countable (sp1)) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact191 («conditional_rule.wedge-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact193 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic140 _ _ _ _ _ fact184 fact185 Shared02.fact337 («conditional_rule.wedge-cardinality-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact194 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic194 _ _ _ _ _ fact184 fact185 Shared02.fact350 («conditional_rule.wedge-weight-at-most-c» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact195 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic9 _ _ fact31 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp8)))
private theorem fact196 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact195 («conditional_rule.wedge-metrizable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact197 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact70 («conditional_rule.wedge-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact198 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact72 («conditional_rule.wedge-countable-chain-condition» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact199 : ¬(FirstCountableTopology (sp1)) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact77 («conditional_rule.wedge-first-countable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact200 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact50 («conditional_rule.wedge-frechet-urysohn» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact201 : ¬(SequentialSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact10 («conditional_rule.wedge-sequential» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact202 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact13 («conditional_rule.wedge-countable-tightness» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact203 : TopologyByExample.RadialSpace (sp1) :=
  propLogic136 _ _ _ _ _ fact184 fact185 fact82 Shared02.fact347 («conditional_rule.wedge-radial» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact204 : SeqCompactSpace (sp1) :=
  propLogic136 _ _ _ _ _ fact184 fact185 fact17 Shared02.fact348 («conditional_rule.wedge-sequentially-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact205 : FrechetUrysohnSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenLongRay)))
private theorem fact206 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OpenLongRay) :=
  propLogic13 _ _ _ fact205 fact36 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact207 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact74 fact206 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OpenLongRay)) (h2 := h2))
private theorem fact208 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OpenLongRay)))
private theorem fact209 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic137 _ _ _ _ _ fact184 fact185 fact208 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact210 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic138 _ _ _ _ _ fact184 fact185 fact88 Shared02.fact344 («conditional_rule.wedge-contains-beta-nat» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact211 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact31 («conditional_rule.wedge-perfectly-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact212 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact28 («conditional_rule.wedge-hereditarily-paracompact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact213 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic140 _ _ _ _ _ fact184 fact185 Shared02.fact339 («conditional_rule.wedge-completely-normal» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact214 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic8 _ _ fact13 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (sp8)))
private theorem fact215 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact214 («conditional_rule.wedge-hereditarily-separable» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact216 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact38 («conditional_rule.wedge-scattered» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact44 («conditional_rule.wedge-zero-dimensional» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact218 : T2Space (sp1) :=
  propLogic136 _ _ _ _ _ fact184 fact185 fact23 Shared02.fact349 («conditional_rule.wedge-t2» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact219 : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
private theorem fact220 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenProblemSpaceProperties.openLongRay_not_bihomogeneous
private theorem fact221 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact220 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.OpenLongRay)))
private theorem fact222 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic47 _ _ _ fact219 fact221 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.OpenLongRay)))
private theorem fact223 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic10 _ _ fact222 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
private theorem fact224 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic133 _ _ _ _ _ fact184 fact185 fact223 («conditional_rule.wedge-totally-separated» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact225 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic15 _ _ _ fact218 fact224 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp1)))
private theorem fact226 : CompletelyRegularSpace (sp8) :=
  propLogic94 _ _ _ _ fact21 fact22 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact227 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic54 _ _ _ _ fact226 fact23 fact208 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp8)))
private theorem fact228 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic139 _ _ _ _ _ fact184 fact185 fact227 («conditional_rule.wedge-f-space-reflection» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h470 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h469 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact213 h470
  exact h469
private theorem fact230 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic8 _ _ fact198 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp1)))
private theorem fact231 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact52 («conditional_rule.wedge-eberlein-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact232 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic134 _ _ _ _ _ fact184 fact185 fact51 («conditional_rule.wedge-corson-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact233 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact234 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic9 _ _ fact233 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact235 : PreconnectedSpace (sp8) :=
  propLogic167 _ _ _ fact234 fact41 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact236 : PreconnectedSpace (sp1) :=
  propLogic135 _ _ _ _ _ fact184 fact185 fact235 Shared02.fact341 («conditional_rule.wedge-connected» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact237 : CompactSpace (sp1) :=
  propLogic135 _ _ _ _ _ fact184 fact185 fact56 Shared02.fact338 («conditional_rule.wedge-compact» (X := (sp8)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))
private theorem fact238 : ¬(SecondCountableTopology (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact102 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact239 : ¬(Finite (sp2)) :=
  propLogic9 _ _ fact238 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact240 : ¬(Countable (sp2)) :=
  propLogic126 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact89 («conditional_rule.wedge-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact241 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic132 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact78 fact62 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact242 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic127 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact117 fact65 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact243 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact86 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact244 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic124 _ _ _ _ _ Shared02.fact107 fact184 fact70 («conditional_rule.wedge-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact245 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic125 _ _ _ _ _ Shared02.fact107 fact184 fact72 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact246 : ¬(FirstCountableTopology (sp2)) :=
  propLogic125 _ _ _ _ _ Shared02.fact107 fact184 fact77 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact247 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic125 _ _ _ _ _ Shared02.fact107 fact184 fact50 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact248 : ¬(SequentialSpace (sp2)) :=
  propLogic124 _ _ _ _ _ Shared02.fact107 fact184 fact10 («conditional_rule.wedge-sequential» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact249 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic125 _ _ _ _ _ Shared02.fact107 fact184 fact13 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact250 : TopologyByExample.RadialSpace (sp2) :=
  propLogic127 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact114 fact82 («conditional_rule.wedge-radial» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact251 : SeqCompactSpace (sp2) :=
  propLogic127 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact116 fact17 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact252 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic195 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact108 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact253 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic130 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact83 fact88 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact254 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact85 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact255 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact109 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact256 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic126 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact80 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact257 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact88 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact258 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact115 («conditional_rule.wedge-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact118 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact260 : T2Space (sp2) :=
  propLogic127 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact99 fact23 («conditional_rule.wedge-t2» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact261 : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogic27 _ _ _ Shared02.fact82 Shared02.fact96 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact262 : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ fact261 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
private theorem fact263 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic128 _ _ _ _ _ Shared02.fact107 fact184 fact262 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact264 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic15 _ _ _ fact260 fact263 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp2)))
private theorem fact265 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic196 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact104 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := by
  have h542 : (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (CompletelyNormalSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp2))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp2))
  have h541 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) := propLogic8 (CompletelyNormalSpace (sp2)) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) fact256 h542
  exact h541
private theorem fact267 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic8 _ _ fact245 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp2)))
private theorem fact268 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic126 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact98 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact269 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic126 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact87 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact270 : PreconnectedSpace (sp2) :=
  propLogic132 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact82 fact235 («conditional_rule.wedge-connected» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact271 : CompactSpace (sp2) :=
  propLogic132 _ _ _ _ _ Shared02.fact107 fact184 Shared02.fact79 fact56 («conditional_rule.wedge-compact» (X := (TopologyByExample.Helly.Space)) (Y := (sp8)))
private theorem fact272 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ Shared02.fact167 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact273 : ¬(SecondCountableTopology (sp3)) :=
  propLogic48 _ _ fact272 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact274 : ¬(Finite (sp3)) :=
  propLogic9 _ _ fact273 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact167 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact276 : ¬(Countable (sp3)) :=
  propLogic9 _ _ fact275 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact277 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic4 _ _ Shared02.fact158 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact278 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic1 _ _ Shared02.fact166 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact279 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic48 _ _ Shared02.fact169 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact280 : ∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ Shared02.fact164 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact281 : ¬(FirstCountableTopology (sp3)) :=
  propLogic4 _ _ Shared02.fact171 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact282 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic48 _ _ Shared02.fact162 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact283 : ¬(SequentialSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact178 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact284 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic168 _ _ _ _ Shared02.fact154 Shared02.fact155 Shared02.fact165 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact285 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic48 _ _ Shared02.fact165 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact286 : ¬(SeqCompactSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact176 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := by
  have h584 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.nonempty
  exact h584
private theorem fact288 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h585 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition287
  propLogic45 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact289 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic1 _ _ Shared02.fact157 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact290 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact175 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact291 : T2Space (sp3) :=
  propLogic2 _ _ Shared02.fact155 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact292 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic48 _ _ Shared02.fact159 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact293 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic30 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact294 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact174 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact295 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h600 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition287
  propLogic68 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h603 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition287
  propLogic68 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact297 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h607 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition287
  propLogic68 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact298 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic9 _ _ fact297 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact299 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic48 _ _ Shared02.fact156 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact300 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic48 _ _ Shared02.fact168 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact301 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact170 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact302 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic4 _ _ Shared02.fact163 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact303 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic45 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact304 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact305 : CompactSpace (sp3) :=
  have _h623 : Nonempty TopologyByExample.MeasureAlgebraStoneSpace.Space := condition287
  propLogic2 _ _ Shared02.fact154 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
private theorem fact306 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic45 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
private theorem fact307 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic45 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact308 : ¬(SecondCountableTopology (sp0)) :=
  propLogic128 _ _ _ _ _ fact306 fact307 Shared01.fact313 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact309 : ¬(Finite (sp0)) :=
  propLogic9 _ _ fact308 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact310 : ¬(Countable (sp0)) :=
  propLogic126 _ _ _ _ _ fact306 fact307 Shared01.fact303 («conditional_rule.wedge-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact311 : ¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) ≤ Cardinal.continuum) :=
  propLogic126 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact140 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact312 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic125 _ _ _ _ _ fact306 fact307 fact311 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact313 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic128 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact139 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact314 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic124 _ _ _ _ _ fact306 fact307 fact313 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact315 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic128 _ _ _ _ _ fact306 fact307 Shared01.fact310 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact316 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic128 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact164 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact317 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic124 _ _ _ _ _ fact306 fact307 fact316 («conditional_rule.wedge-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact318 : ¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic126 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact147 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact319 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic125 _ _ _ _ _ fact306 fact307 fact318 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact320 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic126 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact159 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact321 : ¬(FirstCountableTopology (sp0)) :=
  propLogic125 _ _ _ _ _ fact306 fact307 fact320 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact322 : ¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic125 _ _ _ _ _ Shared03.fact161 fact184 fact50 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact323 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic125 _ _ _ _ _ fact306 fact307 fact322 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact324 : ¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic124 _ _ _ _ _ Shared03.fact161 fact184 fact10 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact325 : ¬(SequentialSpace (sp0)) :=
  propLogic124 _ _ _ _ _ fact306 fact307 fact324 («conditional_rule.wedge-sequential» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact326 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic125 _ _ _ _ _ Shared03.fact161 fact184 fact13 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact327 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic125 _ _ _ _ _ fact306 fact307 fact326 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact328 : TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic127 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact171 fact82 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact329 : TopologyByExample.RadialSpace (sp0) :=
  propLogic127 _ _ _ _ _ fact306 fact307 Shared01.fact311 fact328 («conditional_rule.wedge-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact330 : SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic127 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact174 fact17 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact331 : SeqCompactSpace (sp0) :=
  propLogic127 _ _ _ _ _ fact306 fact307 Shared01.fact318 fact330 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact332 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic195 _ _ _ _ _ fact306 fact307 Shared01.fact309 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact333 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic130 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact144 fact88 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact334 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic130 _ _ _ _ _ fact306 fact307 Shared01.fact297 fact333 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact335 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic128 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact170 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact336 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic124 _ _ _ _ _ fact306 fact307 fact335 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact337 : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic124 _ _ _ _ _ Shared03.fact161 fact184 fact28 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact338 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic124 _ _ _ _ _ fact306 fact307 fact337 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact339 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic132 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact142 fact123 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact340 : CompletelyNormalSpace (sp0) :=
  propLogic132 _ _ _ _ _ fact306 fact307 Shared01.fact288 fact339 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact341 : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))) :=
  propLogic128 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact165 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact342 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic124 _ _ _ _ _ fact306 fact307 fact341 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact343 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic128 _ _ _ _ _ fact306 fact307 Shared01.fact312 («conditional_rule.wedge-scattered» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic128 _ _ _ _ _ fact306 fact307 Shared01.fact302 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact345 : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic127 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact138 fact23 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact346 : T2Space (sp0) :=
  propLogic127 _ _ _ _ _ fact306 fact307 Shared01.fact319 fact345 («conditional_rule.wedge-t2» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact347 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic67 _ _ Shared01.fact274 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact348 : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic197 _ _ _ _ Shared01.fact319 fact347 Shared01.fact302 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact349 : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic8 _ _ fact348 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
private theorem fact350 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic128 _ _ _ _ _ fact306 fact307 fact349 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact351 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic15 _ _ _ fact346 fact350 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact352 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic196 _ _ _ _ _ fact306 fact307 Shared01.fact306 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact353 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic132 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact143 fact235 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact354 : PreconnectedSpace (sp0) :=
  propLogic132 _ _ _ _ _ fact306 fact307 Shared01.fact293 fact353 («conditional_rule.wedge-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact355 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic30 _ _ _ Shared00.fact99 Shared00.fact82 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact356 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic48 _ _ fact355 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
private theorem fact357 : ¬(LocallyConnectedSpace (sp0)) :=
  propLogic128 _ _ _ _ _ fact306 fact307 fact356 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h730 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (PreconnectedSpace (sp0)) → (LocallyConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : PreconnectedSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp0))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp0))
  have h719 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic16 (PreconnectedSpace (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) (LocallyConnectedSpace (sp0)) fact354 fact357 h730
  exact h719
private theorem fact359 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic8 _ _ fact319 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact360 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic126 _ _ _ _ _ fact306 fact307 Shared01.fact305 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact361 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic126 _ _ _ _ _ fact306 fact307 Shared01.fact301 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact362 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8)) :=
  propLogic132 _ _ _ _ _ Shared03.fact161 fact184 Shared03.fact137 fact56 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (sp8)))
private theorem fact363 : CompactSpace (sp0) :=
  propLogic132 _ _ _ _ _ fact306 fact307 Shared01.fact276 fact362 («conditional_rule.wedge-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (Y := (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (sp8))))
private theorem fact364 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact234 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact365 : ¬(Finite (sp8)) :=
  propLogic59 _ _ fact364 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact366 : ¬(PreirreducibleSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ fact68 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact367 : ¬(ExtremallyDisconnected TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact41 fact366 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact368 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic10 _ _ fact367 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact369 : TopologyByExample.ArcConnectedSpace (sp8) := TopologyByExample.LongCircle.arcConnectedSpace
private theorem fact370 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (sp8)))
private theorem fact371 : ¬(LocallyPathConnectedSpace (sp8)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h754 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace (sp8)) → (LocallyPathConnectedSpace (sp8)) := by
    clear * -
    let X : Type _ := sp8
    intro h1 h2
    let : TopologyByExample.PathPreconnectedSpace (sp8) := h2
    first
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := h1) : LocallyPathConnectedSpace (sp8))
    | exact («conditional_rule.linearly-orderable-path-connected-implies-locally-path-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyPathConnectedSpace (sp8))
  have h751 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic14 (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) (LocallyPathConnectedSpace (sp8)) (TopologyByExample.PathPreconnectedSpace (sp8)) fact370 fact371 h754
  exact h751
private theorem fact373 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic8 _ _ fact72 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp8)))
-- 0000000000001100000000000000: product(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact12, fact11, fact14, fact15, fact18, fact19, fact25, fact26, fact29, fact32, fact33, fact39, fact45, fact46, fact47, fact48, fact49, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (12288 : Nat).testBit i.val) :=
  Core.mk_realises 12288 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact12) (dec_false fact11) (dec_false fact14) (dec_false fact15) (dec_true fact18) (dec_true fact19) (dec_false fact25) (dec_false fact26) (dec_false fact29) (dec_false fact32) (dec_false fact33) (dec_false fact39) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact53) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact57, fact24⟩, realises0⟩
-- 0011000000011100000000000000: sum(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact58, fact59, fact63, fact66, fact67, fact71, fact73, fact78, fact79, fact80, fact81, fact83, fact84, fact85, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (14348 : Nat).testBit i.val) :=
  Core.mk_realises 14348 (dec_false fact58) (dec_false fact59) (dec_true fact63) (dec_true fact66) (dec_false fact67) (dec_false fact71) (dec_false fact73) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14348 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact104, fact105⟩, realises9⟩
-- 0000000000011100010000000000: sum(fort-two-to-c, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (145408 : Nat).testBit i.val) :=
  Core.mk_realises 145408 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (145408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact135, fact136⟩, realises22⟩
-- 0011000011111100110000000000: sum(fort-uncountable, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212748 : Nat).testBit i.val) :=
  Core.mk_realises 212748 (dec_false fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_true fact148) (dec_true fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212748 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact167, fact168⟩, realises26⟩
-- 0000001000000010000011100000: measure-algebra-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraTwoToC.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraTwoToC.Space, @OrderTopology TopologyByExample.MeasureAlgebraTwoToC.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space)) := ⟨Shared02.fact192, fact169, Shared02.fact186, Shared02.fact185, Shared02.fact201, Shared02.fact203, Shared02.fact187, Shared02.fact200, Shared02.fact194, Shared02.fact206, Shared02.fact196, fact170, Shared02.fact207, Shared02.fact197, Shared02.fact188, Shared02.fact205, fact171, Shared02.fact189, Shared02.fact204, fact172, Shared02.fact211, Shared02.fact190, fact173, fact175, Shared02.fact198, Shared02.fact202, Shared02.fact195, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.MeasureAlgebraTwoToC.Space) = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  Core.mk_realises 7356480 (dec_false Shared02.fact192) (dec_false fact169) (dec_false Shared02.fact186) (dec_false Shared02.fact185) (dec_false Shared02.fact201) (dec_false Shared02.fact203) (dec_true Shared02.fact187) (dec_false Shared02.fact200) (dec_false Shared02.fact194) (dec_false Shared02.fact206) (dec_false Shared02.fact196) (dec_false fact170) (dec_false Shared02.fact207) (dec_false Shared02.fact197) (dec_true Shared02.fact188) (dec_false Shared02.fact205) (dec_false fact171) (dec_false Shared02.fact189) (dec_false Shared02.fact204) (dec_false fact172) (dec_true Shared02.fact211) (dec_true Shared02.fact190) (dec_true fact173) (dec_false fact175) (dec_false Shared02.fact198) (dec_false Shared02.fact202) (dec_false Shared02.fact195) (dec_false fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356480 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraTwoToC.Space), inferInstance, ⟨Shared02.fact183, Shared02.fact184⟩, realises78⟩
-- 0001001000000010000011100000: measure-algebra-stone-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Countable TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.MeasureAlgebraStoneSpace.Space, @OrderTopology TopologyByExample.MeasureAlgebraStoneSpace.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space)) := ⟨Shared02.fact156, fact177, Shared02.fact158, Shared02.fact166, Shared02.fact169, Shared02.fact167, Shared02.fact164, Shared02.fact171, Shared02.fact162, Shared02.fact178, Shared02.fact165, Shared02.fact177, Shared02.fact176, Shared02.fact172, Shared02.fact157, Shared02.fact175, Shared02.fact173, Shared02.fact159, Shared02.fact174, fact178, Shared02.fact182, Shared02.fact152, Shared02.fact153, fact180, Shared02.fact168, Shared02.fact170, Shared02.fact163, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.MeasureAlgebraStoneSpace.Space) = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  Core.mk_realises 7356488 (dec_false Shared02.fact156) (dec_false fact177) (dec_false Shared02.fact158) (dec_true Shared02.fact166) (dec_false Shared02.fact169) (dec_false Shared02.fact167) (dec_true Shared02.fact164) (dec_false Shared02.fact171) (dec_false Shared02.fact162) (dec_false Shared02.fact178) (dec_false Shared02.fact165) (dec_false Shared02.fact177) (dec_false Shared02.fact176) (dec_false Shared02.fact172) (dec_true Shared02.fact157) (dec_false Shared02.fact175) (dec_false Shared02.fact173) (dec_false Shared02.fact159) (dec_false Shared02.fact174) (dec_false fact178) (dec_true Shared02.fact182) (dec_true Shared02.fact152) (dec_true Shared02.fact153) (dec_false fact180) (dec_false Shared02.fact168) (dec_false Shared02.fact170) (dec_false Shared02.fact163) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MeasureAlgebraStoneSpace.Space), inferInstance, ⟨Shared02.fact154, Shared02.fact155⟩, realises79⟩
-- 0000000000011100000000000001: wedge(long-circle, uniform-cone(fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(Finite (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), @OrderTopology (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space)))) := ⟨fact189, fact192, fact193, fact194, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact209, fact210, fact211, fact212, fact213, fact215, fact216, fact217, fact225, fact228, fact229, fact230, fact231, fact232, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  Core.mk_realises 134232064 (dec_false fact189) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_true fact204) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact225) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.UniformCone (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact237, fact218⟩, realises137⟩
-- 0011000000011100000000000001: wedge(helly-space, long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact264, fact265, fact266, fact267, fact268, fact269, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  Core.mk_realises 134232076 (dec_false fact239) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134232076 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.Helly.Space) (OnePoint TopologyByExample.OpenLongRay)), inferInstance, ⟨fact271, fact260⟩, realises139⟩
-- 0001001000000110000000000001: uniform-cone(measure-algebra-stone-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space))) := ⟨fact274, fact276, fact277, fact278, fact279, fact275, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact288, fact289, fact290, fact293, fact292, fact294, fact295, fact296, fact298, fact297, fact299, fact300, fact301, fact302, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)) = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  Core.mk_realises 134242376 (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact275) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact293) (dec_false fact292) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242376 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraStoneSpace.Space)), inferInstance, ⟨fact305, fact291⟩, realises150⟩
-- 0000000000011100010000000001: wedge(uniform-cone(double-arrow), wedge(compact-supercontinuum-star, long-circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay)))) := ⟨fact309, fact310, fact312, fact314, fact315, fact317, fact319, fact321, fact323, fact325, fact327, fact329, fact331, fact332, fact334, fact336, fact338, fact340, fact342, fact343, fact344, fact351, fact352, fact358, fact359, fact360, fact361, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))) = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  Core.mk_realises 134363136 (dec_false fact309) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_false fact323) (dec_false fact325) (dec_false fact327) (dec_true fact329) (dec_true fact331) (dec_true fact332) (dec_false fact334) (dec_false fact336) (dec_false fact338) (dec_true fact340) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact351) (dec_false fact352) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (OnePoint TopologyByExample.OpenLongRay))), inferInstance, ⟨fact363, fact346⟩, realises152⟩
-- 0011000000011100010000000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OpenLongRay) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OpenLongRay)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(∃ o : LinearOrder (OnePoint TopologyByExample.OpenLongRay), @OrderTopology (OnePoint TopologyByExample.OpenLongRay) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact365, fact191, fact62, fact65, fact195, fact70, fact72, fact77, fact50, fact10, fact13, fact82, fact17, fact208, fact88, fact31, fact28, fact123, fact214, fact38, fact44, fact368, fact227, fact372, fact373, fact52, fact51, fact235⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  Core.mk_realises 134363148 (dec_false fact365) (dec_false fact191) (dec_true fact62) (dec_true fact65) (dec_false fact195) (dec_false fact70) (dec_false fact72) (dec_false fact77) (dec_false fact50) (dec_false fact10) (dec_false fact13) (dec_true fact82) (dec_true fact17) (dec_true fact208) (dec_false fact88) (dec_false fact31) (dec_false fact28) (dec_true fact123) (dec_false fact214) (dec_false fact38) (dec_false fact44) (dec_false fact368) (dec_false fact227) (dec_false fact372) (dec_false fact373) (dec_false fact52) (dec_false fact51) (dec_true fact235)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134363148 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, ⟨fact56, fact23⟩, realises154⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
