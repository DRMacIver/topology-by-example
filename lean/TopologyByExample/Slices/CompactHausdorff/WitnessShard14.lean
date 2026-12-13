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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalityOnlyMainClosures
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
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp1 := (TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp2 := TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp3 := TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp4 := (TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)
private noncomputable abbrev sp6 := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)
private noncomputable abbrev sp7 := (TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)
private noncomputable abbrev sp8 := (ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)
private theorem fact0 : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ Shared00.fact323 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact1 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2 : ¬(Finite (sp4)) :=
  propLogic56 _ _ _ fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(Countable TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ Shared00.fact323 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4 : ¬(Countable (sp4)) :=
  propLogic56 _ _ _ fact3 («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact5 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.stoneCechUncountable_not_cardinalityAtMostTwoToC
private theorem fact6 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic4 _ _ fact5 (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h1 := h1))
private theorem fact7 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic56 _ _ _ fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact8 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic56 _ _ _ Shared00.fact323 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact9 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ Shared00.fact313 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 _ _ _ Shared00.fact312 fact9 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact11 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic56 _ _ _ fact10 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact12 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic56 _ _ _ Shared00.fact319 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact13 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ _ Shared00.fact313 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact14 : T1Space TopologyByExample.StoneCechUncountable.Space :=
  propLogic5 _ _ Shared00.fact316 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact15 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic6 _ _ _ _ Shared00.fact312 fact14 fact6 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact16 : ¬(FirstCountableTopology (sp4)) :=
  propLogic56 _ _ _ fact15 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact17 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact18 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic77 _ _ _ Shared00.fact317 fact17 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact19 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic56 _ _ _ fact18 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact20 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic13 _ _ Shared00.fact312 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact21 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic77 _ _ _ Shared00.fact317 fact1 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact22 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic7 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact23 : ¬(SequentialSpace (sp4)) :=
  propLogic56 _ _ _ fact22 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact24 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic80 _ _ _ _ _ Shared00.fact315 Shared00.fact312 Shared00.fact316 fact1 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4))
private theorem fact25 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact26 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic56 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact27 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic10 _ _ _ _ Shared00.fact312 Shared00.fact316 fact21 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact28 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic56 _ _ _ fact27 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact29 : ¬(SeqCompactSpace (sp4)) :=
  propLogic56 _ _ _ fact21 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact30 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic141 _ _ _ Shared02.fact286 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact31 : TopologyByExample.ContainsBetaNat (sp4) :=
  propLogic119 _ _ _ fact24 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact32 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 _ _ _ fact20 fact15 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact33 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic56 _ _ _ fact32 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact34 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic0 _ _ fact24 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact35 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic1 _ _ _ Shared00.fact316 fact34 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact36 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic56 _ _ _ fact35 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact37 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic56 _ _ _ fact34 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact38 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ Shared00.fact319 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact39 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic56 _ _ _ fact38 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact40 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic64 _ _ _ Shared00.fact312 fact21 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact41 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic56 _ _ _ fact40 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact43 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic71 _ _ _ Shared02.fact278 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact44 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic71 _ _ _ Shared02.fact284 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h91 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h90 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic7 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) fact20 fact21 h91
  exact h90
private theorem fact46 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared00.fact312 Shared02.fact256 fact45 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact47 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic56 _ _ _ fact9 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact48 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact49 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact50 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic56 _ _ _ fact49 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact51 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic56 _ _ _ fact48 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty TopologyByExample.StoneCechUncountable.Space := by
  have h104 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty Circle := by
  have h107 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty (Circle × Circle) := by
  have h108 : Nonempty Circle := condition53
  let : Nonempty Circle := h108
  have h109 : Nonempty Circle := condition53
  let : Nonempty Circle := h109
  have h106 : Nonempty (Circle × Circle) := inferInstance
  exact h106
private theorem fact55 : ¬(PreconnectedSpace (sp4)) :=
  have _h105 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  have _h110 : Nonempty (Circle × Circle) := condition54
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact56 : CompactSpace (sp4) :=
  propLogic118 _ _ _ Shared00.fact312 Shared02.fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact57 : T2Space (sp4) :=
  propLogic118 _ _ _ Shared00.fact316 Shared02.fact293 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact58 : ¬(Finite (sp7)) :=
  propLogic56 _ _ _ Shared02.fact223 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact59 : ¬(Countable (sp7)) :=
  propLogic56 _ _ _ Shared02.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact60 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic56 _ _ _ Shared02.fact217 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact61 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic118 _ _ _ Shared02.fact225 Shared02.fact296 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact62 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact245 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact241 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact64 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ _ Shared02.fact227 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact65 : ¬(FirstCountableTopology (sp7)) :=
  propLogic56 _ _ _ Shared02.fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact66 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact238 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact67 : ¬(SequentialSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact248 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact68 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact228 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact69 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact247 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(SeqCompactSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact246 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact71 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic141 _ _ _ Shared02.fact286 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact72 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic119 _ _ _ Shared02.fact224 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact73 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact244 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact74 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact240 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact75 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact219 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact76 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact242 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact77 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact230 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact78 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic71 _ _ _ Shared02.fact298 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact79 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic56 _ _ _ Shared02.fact234 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact80 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic71 _ _ _ Shared02.fact284 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact81 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact218 Shared02.fact256 Shared02.fact243 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact82 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact232 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact83 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact233 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact84 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact226 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.StoneCechRemainder := by
  have h171 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  exact h171
private theorem fact86 : ¬(PreconnectedSpace (sp7)) :=
  have _h172 : Nonempty TopologyByExample.StoneCechRemainder := condition85
  have _h173 : Nonempty (Circle × Circle) := condition54
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact87 : CompactSpace (sp7) :=
  propLogic118 _ _ _ Shared02.fact218 Shared02.fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact88 : T2Space (sp7) :=
  propLogic118 _ _ _ Shared02.fact221 Shared02.fact293 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact89 : ¬(Finite (sp6)) :=
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact90 : ¬(Countable (sp6)) :=
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact91 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic71 _ _ _ fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact92 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic71 _ _ _ Shared00.fact323 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact93 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic71 _ _ _ fact10 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact94 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic71 _ _ _ Shared00.fact319 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact95 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic71 _ _ _ Shared00.fact313 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact96 : ¬(FirstCountableTopology (sp6)) :=
  propLogic71 _ _ _ fact15 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact97 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic71 _ _ _ fact18 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact98 : ¬(SequentialSpace (sp6)) :=
  propLogic71 _ _ _ fact22 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact99 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic71 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact100 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic71 _ _ _ fact27 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact101 : ¬(SeqCompactSpace (sp6)) :=
  propLogic71 _ _ _ fact21 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact102 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact103 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic141 _ _ _ fact24 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact104 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic71 _ _ _ fact32 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact105 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic71 _ _ _ fact35 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact106 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic71 _ _ _ fact34 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact107 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic71 _ _ _ fact38 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact108 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact109 : ZeroDimensionalSpace (sp6) :=
  propLogic118 _ _ _ Shared03.fact132 Shared00.fact324 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact110 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic56 _ _ _ Shared03.fact109 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact111 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic56 _ _ _ Shared03.fact110 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact112 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact79 Shared00.fact312 fact45 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact113 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic71 _ _ _ fact9 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact114 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic71 _ _ _ fact49 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact115 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic71 _ _ _ fact48 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty (ℕ → Bool) := by
  have h234 : Nonempty (ℕ → Bool) := inferInstance
  exact h234
private theorem fact117 : ¬(PreconnectedSpace (sp6)) :=
  have _h235 : Nonempty (ℕ → Bool) := condition116
  have _h236 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact118 : CompactSpace (sp6) :=
  propLogic118 _ _ _ Shared03.fact79 Shared00.fact312 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact119 : T2Space (sp6) :=
  propLogic118 _ _ _ Shared03.fact128 Shared00.fact316 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact120 : ¬(Finite (sp8)) :=
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact121 : ¬(Countable (sp8)) :=
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact122 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic71 _ _ _ Shared02.fact217 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact123 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic118 _ _ _ Shared03.fact130 Shared02.fact225 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact124 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact245 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact125 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact241 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact126 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic71 _ _ _ Shared02.fact227 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact127 : ¬(FirstCountableTopology (sp8)) :=
  propLogic71 _ _ _ Shared02.fact236 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact128 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact238 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact129 : ¬(SequentialSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact248 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact130 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact228 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact131 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact247 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact132 : ¬(SeqCompactSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact246 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact133 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact134 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic141 _ _ _ Shared02.fact224 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact135 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact244 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact136 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact240 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact137 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact219 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact138 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact242 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact139 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact140 : ZeroDimensionalSpace (sp8) :=
  propLogic118 _ _ _ Shared03.fact132 Shared02.fact249 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact141 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic56 _ _ _ Shared03.fact109 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact142 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic56 _ _ _ Shared03.fact110 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact143 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact79 Shared02.fact218 Shared02.fact243 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact144 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact232 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact145 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact233 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact146 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic71 _ _ _ Shared02.fact226 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact147 : ¬(PreconnectedSpace (sp8)) :=
  have _h297 : Nonempty (ℕ → Bool) := condition116
  have _h298 : Nonempty TopologyByExample.StoneCechRemainder := condition85
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact148 : CompactSpace (sp8) :=
  propLogic118 _ _ _ Shared03.fact79 Shared02.fact218 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact149 : T2Space (sp8) :=
  propLogic118 _ _ _ Shared03.fact128 Shared02.fact221 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact150 : ¬(Finite (sp1)) :=
  propLogic98 _ _ _ Shared02.fact223 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact151 : ¬(Countable (sp1)) :=
  propLogic98 _ _ _ Shared02.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact152 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared02.fact217 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact153 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic96 _ _ _ Shared00.fact323 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact154 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact245 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact155 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact241 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact156 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared02.fact227 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact157 : ¬(FirstCountableTopology (sp1)) :=
  propLogic98 _ _ _ Shared02.fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact158 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact238 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact159 : ¬(SequentialSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact248 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact160 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact228 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact161 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact247 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact162 : ¬(SeqCompactSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact246 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact163 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  propLogic103 _ _ _ Shared02.fact239 Shared00.fact318 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact164 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic105 _ _ _ Shared02.fact224 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact165 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact244 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact166 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact240 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact167 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact219 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact168 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact242 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact169 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact230 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact170 : ZeroDimensionalSpace (sp1) :=
  propLogic100 _ _ _ Shared02.fact249 Shared00.fact324 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact171 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic98 _ _ _ Shared02.fact234 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact172 : TopologyByExample.FSpace (sp1) :=
  propLogic100 _ _ _ Shared02.fact220 Shared00.fact315 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact173 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared02.fact218 Shared00.fact312 Shared02.fact243 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact174 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact232 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact175 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact233 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact176 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact226 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact177 : ¬(PreconnectedSpace (sp1)) :=
  have _h359 : Nonempty TopologyByExample.StoneCechRemainder := condition85
  have _h360 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic61 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact178 : CompactSpace (sp1) :=
  propLogic100 _ _ _ Shared02.fact218 Shared00.fact312 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact179 : T2Space (sp1) :=
  propLogic100 _ _ _ Shared02.fact221 Shared00.fact316 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact180 : ¬(PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ Shared00.fact313 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact181 : ¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic29 _ _ _ Shared00.fact314 fact180 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h371 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition183 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := by
  have h373 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  exact h373
private theorem fact184 : ¬(Finite (sp0)) :=
  have _h372 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h374 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact63 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact185 : ¬(Countable (sp0)) :=
  have _h377 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h378 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact53 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact186 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h381 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h382 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact43 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact187 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h385 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h386 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact42 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h389 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h390 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact70 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact189 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h393 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic40 _ _ Shared02.fact68 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact190 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h396 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic40 _ _ Shared02.fact54 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact191 : ¬(FirstCountableTopology (sp0)) :=
  have _h399 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic40 _ _ Shared02.fact65 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact192 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact39 Shared01.fact293 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact193 : FrechetUrysohnSpace (sp0) :=
  propLogic13 _ _ fact192 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact194 : SequentialSpace (sp0) :=
  propLogic13 _ _ fact193 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact195 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic101 _ _ _ _ _ _ _ Shared02.fact40 Shared02.fact41 Shared02.fact57 Shared01.fact309 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact196 : TopologyByExample.RadialSpace (sp0) :=
  propLogic13 _ _ fact193 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact197 : SeqCompactSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact74 Shared01.fact326 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact198 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h414 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h415 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic105 _ _ _ Shared02.fact67 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact199 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic52 _ _ fact195 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp0)))
private theorem fact200 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h420 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic40 _ _ Shared02.fact72 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact201 : T2Space (sp0) :=
  propLogic23 _ _ _ Shared02.fact41 Shared01.fact296 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact202 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic123 _ _ _ _ _ _ _ _ _ Shared02.fact72 Shared01.fact319 Shared01.fact307 Shared01.fact312 («conditional_rule.product-frechet-urysohn-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact203 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic1 _ _ _ fact201 fact202 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact204 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h429 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h430 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic106 _ _ _ Shared02.fact69 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact205 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h433 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h434 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic96 _ _ _ Shared01.fact311 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact206 : ZeroDimensionalSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact48 Shared01.fact298 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact207 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h439 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic40 _ _ Shared02.fact62 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact208 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h442 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h443 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic106 _ _ _ Shared02.fact64 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact209 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h446 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h447 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic107 _ _ _ _ _ Shared02.fact40 Shared02.fact71 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact210 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h450 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h451 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact60 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact211 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h454 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h455 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic96 _ _ _ Shared01.fact314 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact212 : ¬(PreconnectedSpace (sp0)) :=
  have _h458 : Nonempty TopologyByExample.FortTwoToC.Space := condition182
  have _h459 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic98 _ _ _ Shared02.fact51 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact213 : CompactSpace (sp0) :=
  propLogic23 _ _ _ Shared02.fact40 Shared01.fact294 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact214 : ¬(Finite (sp5)) :=
  have _h464 : Nonempty (ℕ → Bool) := condition116
  have _h465 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic56 _ _ _ Shared03.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact215 : ¬(Countable (sp5)) :=
  have _h468 : Nonempty (ℕ → Bool) := condition116
  have _h469 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic56 _ _ _ Shared03.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact216 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic47 _ _ _ Shared03.fact76 Shared01.fact292 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact217 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic47 _ _ _ Shared03.fact130 Shared01.fact327 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h476 : Nonempty (ℕ → Bool) := condition116
  have _h477 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic71 _ _ _ Shared01.fact322 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact219 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h480 : Nonempty (ℕ → Bool) := condition116
  propLogic40 _ _ Shared01.fact305 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact220 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h483 : Nonempty (ℕ → Bool) := condition116
  propLogic40 _ _ Shared01.fact304 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact221 : ¬(FirstCountableTopology (sp5)) :=
  have _h486 : Nonempty (ℕ → Bool) := condition116
  propLogic40 _ _ Shared01.fact299 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact222 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact93 Shared01.fact293 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact223 : FrechetUrysohnSpace (sp5) :=
  propLogic13 _ _ fact222 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact224 : SequentialSpace (sp5) :=
  propLogic57 _ _ _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact128 Shared03.fact113 Shared01.fact308 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact225 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic51 _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact128 Shared03.fact102 Shared01.fact309 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact226 : TopologyByExample.RadialSpace (sp5) :=
  propLogic13 _ _ fact223 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact227 : SeqCompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact117 Shared01.fact326 (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h501 : Nonempty (ℕ → Bool) := condition116
  have _h502 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic119 _ _ _ Shared03.fact118 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact229 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic52 _ _ fact225 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp5)))
private theorem fact230 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h507 : Nonempty (ℕ → Bool) := condition116
  propLogic40 _ _ Shared01.fact324 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact231 : T2Space (sp5) :=
  propLogic47 _ _ _ Shared03.fact128 Shared01.fact296 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact232 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic50 _ _ _ _ _ _ _ _ _ Shared01.fact324 Shared03.fact127 Shared03.fact113 Shared03.fact103 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact233 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic1 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact234 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h516 : Nonempty (ℕ → Bool) := condition116
  have _h517 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic54 _ _ _ Shared01.fact321 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h520 : Nonempty (ℕ → Bool) := condition116
  have _h521 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic56 _ _ _ Shared03.fact123 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact236 : ZeroDimensionalSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact132 Shared01.fact298 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact237 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h526 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic40 _ _ Shared03.fact109 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact238 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h529 : Nonempty (ℕ → Bool) := condition116
  have _h530 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic163 _ _ _ Shared03.fact110 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact239 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h533 : Nonempty (ℕ → Bool) := condition116
  have _h534 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic55 _ _ _ _ _ Shared01.fact294 Shared01.fact323 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact240 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h537 : Nonempty (ℕ → Bool) := condition116
  have _h538 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic71 _ _ _ Shared01.fact313 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact241 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h541 : Nonempty (ℕ → Bool) := condition116
  have _h542 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic71 _ _ _ Shared01.fact314 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact242 : ¬(PreconnectedSpace (sp5)) :=
  have _h545 : Nonempty (ℕ → Bool) := condition116
  have _h546 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic56 _ _ _ Shared03.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact243 : CompactSpace (sp5) :=
  propLogic47 _ _ _ Shared03.fact79 Shared01.fact294 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact244 : ¬(SecondCountableTopology (sp3)) :=
  propLogic60 _ _ fact0 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact245 : ¬(Finite (sp3)) :=
  propLogic2 _ _ fact244 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact246 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic59 _ _ Shared00.fact319 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact247 : ¬(Countable (sp3)) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact248 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic59 _ _ fact6 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact249 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic59 _ _ Shared00.fact323 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact250 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic60 _ _ fact10 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact251 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic59 _ _ Shared00.fact313 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact252 : ¬(FirstCountableTopology (sp3)) :=
  propLogic59 _ _ fact15 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact253 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic60 _ _ fact18 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact254 : ¬(SequentialSpace (sp3)) :=
  propLogic59 _ _ fact22 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact255 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic166 _ _ _ _ Shared00.fact312 Shared00.fact316 fact25 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact256 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic60 _ _ fact25 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact257 : ¬(SeqCompactSpace (sp3)) :=
  propLogic59 _ _ fact21 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact258 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h579 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic35 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact259 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic48 _ _ fact24 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact260 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic59 _ _ fact32 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact261 : T2Space (sp3) :=
  propLogic13 _ _ Shared00.fact316 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact262 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic60 _ _ fact34 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact263 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic1 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact264 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic59 _ _ fact38 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact265 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h594 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic61 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h597 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic61 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact267 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h601 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic61 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact268 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact269 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic60 _ _ fact1 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact270 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic60 _ _ fact9 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact271 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic59 _ _ fact49 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact272 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic59 _ _ fact48 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact273 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic35 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact274 : PreconnectedSpace (sp3) :=
  propLogic5 _ _ fact273 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact275 : CompactSpace (sp3) :=
  have _h617 : Nonempty TopologyByExample.StoneCechUncountable.Space := condition52
  propLogic13 _ _ Shared00.fact312 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact276 : ¬(SecondCountableTopology (sp2)) :=
  propLogic60 _ _ Shared01.fact300 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact277 : ¬(Finite (sp2)) :=
  propLogic2 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact278 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic59 _ _ Shared01.fact305 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact279 : ¬(Countable (sp2)) :=
  propLogic2 _ _ fact278 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact280 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic48 _ _ Shared01.fact292 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact281 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic48 _ _ Shared01.fact327 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact282 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic60 _ _ Shared01.fact322 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact283 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic59 _ _ Shared01.fact304 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact284 : ¬(FirstCountableTopology (sp2)) :=
  propLogic59 _ _ Shared01.fact299 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact285 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic48 _ _ Shared01.fact293 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact286 : FrechetUrysohnSpace (sp2) :=
  propLogic13 _ _ fact285 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2)))
private theorem fact287 : SequentialSpace (sp2) :=
  propLogic48 _ _ Shared01.fact308 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact288 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic58 _ _ _ _ Shared01.fact294 Shared01.fact296 Shared01.fact309 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact289 : TopologyByExample.RadialSpace (sp2) :=
  propLogic13 _ _ fact286 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact290 : SeqCompactSpace (sp2) :=
  propLogic48 _ _ Shared01.fact326 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact291 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h650 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic35 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact292 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic59 _ _ Shared01.fact303 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact293 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic59 _ _ Shared01.fact324 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact294 : T2Space (sp2) :=
  propLogic13 _ _ Shared01.fact296 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact295 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic40 _ _ Shared01.fact324 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact296 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic1 _ _ _ fact294 fact295 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact297 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic59 _ _ Shared01.fact321 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact298 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h665 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic61 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h668 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic61 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact300 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h672 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic61 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact301 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)))
private theorem fact302 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic60 _ _ Shared01.fact317 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact303 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic60 _ _ Shared01.fact313 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact304 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic59 _ _ Shared01.fact314 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact305 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic35 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact306 : PreconnectedSpace (sp2) :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact307 : CompactSpace (sp2) :=
  have _h686 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := condition183
  propLogic13 _ _ Shared01.fact294 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0000000000000110000000000000: sum(stone-cech-uncountable, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) := ⟨fact2, fact4, fact7, fact8, fact11, fact12, fact13, fact16, fact19, fact23, fact26, fact28, fact29, fact30, fact31, fact33, fact36, fact37, fact39, fact41, fact42, fact43, fact44, fact46, fact47, fact50, fact51, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) = (fun i ↦ (24576 : Nat).testBit i.val) :=
  Core.mk_realises 24576 (dec_false fact2) (dec_false fact4) (dec_false fact7) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact16) (dec_false fact19) (dec_false fact23) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_true fact30) (dec_true fact31) (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact50) (dec_false fact51) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact56, fact57⟩, realises17⟩
-- 0001000000000110000000000000: sum(stone-cech-remainder, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) = (fun i ↦ (24584 : Nat).testBit i.val) :=
  Core.mk_realises 24584 (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), inferInstance, ⟨fact87, fact88⟩, realises18⟩
-- 0000000000000110000010000000: sum(cantor-set, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  Core.mk_realises 1073152 (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact118, fact119⟩, realises48⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact148, fact149⟩, realises49⟩
-- 0000000000000010000010100000: sum(stone-cech-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  Core.mk_realises 5259264 (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact178, fact179⟩, realises75⟩
-- 0000000000000010000011100000: stone-cech-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Countable TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space)) := ⟨fact1, fact3, fact6, Shared00.fact323, fact10, Shared00.fact319, Shared00.fact313, fact15, fact18, fact22, fact25, fact27, fact21, Shared00.fact318, fact24, fact32, fact35, fact34, fact38, fact40, Shared00.fact324, Shared00.fact314, Shared00.fact315, fact45, fact9, fact49, fact48, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.StoneCechUncountable.Space) = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  Core.mk_realises 7356416 (dec_false fact1) (dec_false fact3) (dec_false fact6) (dec_false Shared00.fact323) (dec_false fact10) (dec_false Shared00.fact319) (dec_false Shared00.fact313) (dec_false fact15) (dec_false fact18) (dec_false fact22) (dec_false fact25) (dec_false fact27) (dec_false fact21) (dec_false Shared00.fact318) (dec_true fact24) (dec_false fact32) (dec_false fact35) (dec_false fact34) (dec_false fact38) (dec_false fact40) (dec_true Shared00.fact324) (dec_true Shared00.fact314) (dec_true Shared00.fact315) (dec_false fact45) (dec_false fact9) (dec_false fact49) (dec_false fact48) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechUncountable.Space), inferInstance, ⟨Shared00.fact312, Shared00.fact316⟩, realises77⟩
-- 0000000011111100000010000010: product(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact203, fact202, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact192, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  Core.mk_realises 68173568 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact203) (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact192) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact213, fact201⟩, realises103⟩
-- 0011000011111100000010000010: product(cantor-set, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact233, fact232, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact222, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  Core.mk_realises 68173580 (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact233) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact222) (dec_false fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact243, fact231⟩, realises104⟩
-- 0011000011111100110010000010: todorcevic-corson-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space)) := ⟨Shared01.fact317, Shared01.fact306, Shared01.fact292, Shared01.fact327, Shared01.fact322, Shared01.fact305, Shared01.fact304, Shared01.fact299, Shared01.fact307, Shared01.fact308, Shared01.fact309, Shared01.fact325, Shared01.fact326, Shared01.fact320, Shared01.fact303, Shared01.fact324, Shared01.fact295, Shared01.fact297, Shared01.fact321, Shared01.fact311, Shared01.fact298, Shared01.fact316, Shared01.fact318, Shared01.fact323, Shared01.fact313, Shared01.fact314, Shared01.fact293, Shared01.fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (TopologyByExample.TodorcevicCorsonCompact.Space) = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  Core.mk_realises 68370188 (dec_false Shared01.fact317) (dec_false Shared01.fact306) (dec_true Shared01.fact292) (dec_true Shared01.fact327) (dec_false Shared01.fact322) (dec_false Shared01.fact305) (dec_false Shared01.fact304) (dec_false Shared01.fact299) (dec_true Shared01.fact307) (dec_true Shared01.fact308) (dec_true Shared01.fact309) (dec_true Shared01.fact325) (dec_true Shared01.fact326) (dec_true Shared01.fact320) (dec_false Shared01.fact303) (dec_false Shared01.fact324) (dec_true Shared01.fact295) (dec_true Shared01.fact297) (dec_false Shared01.fact321) (dec_false Shared01.fact311) (dec_true Shared01.fact298) (dec_false Shared01.fact316) (dec_false Shared01.fact318) (dec_false Shared01.fact323) (dec_false Shared01.fact313) (dec_false Shared01.fact314) (dec_true Shared01.fact293) (dec_false Shared01.fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TodorcevicCorsonCompact.Space), inferInstance, ⟨Shared01.fact294, Shared01.fact296⟩, realises107⟩
-- 0000000000000110000000000001: uniform-cone(stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) := ⟨fact245, fact247, fact248, fact249, fact250, fact246, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact263, fact262, fact264, fact265, fact266, fact268, fact267, fact269, fact270, fact271, fact272, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  Core.mk_realises 134242304 (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact246) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact263) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact268) (dec_false fact267) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact275, fact261⟩, realises147⟩
-- 0011000011111100000000000011: uniform-cone(todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) := ⟨fact277, fact279, fact280, fact281, fact282, fact278, fact283, fact284, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact296, fact295, fact297, fact298, fact299, fact301, fact300, fact302, fact303, fact304, fact285, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  Core.mk_realises 201342732 (dec_false fact277) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact278) (dec_false fact283) (dec_false fact284) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact296) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact285) (dec_true fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact307, fact294⟩, realises168⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
