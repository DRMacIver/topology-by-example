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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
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
  propLogic4 _ _ Shared02.fact335 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact1 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2 : ¬(Finite (sp4)) :=
  propLogic60 _ _ _ fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(Countable TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ Shared02.fact331 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact4 : ¬(Countable (sp4)) :=
  propLogic60 _ _ _ fact3 («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact5 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic12 _ _ _ _ Shared02.fact324 Shared02.fact328 Shared02.fact335 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3))
private theorem fact6 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic60 _ _ _ fact5 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact7 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic60 _ _ _ Shared02.fact335 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact8 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic3 _ _ Shared02.fact325 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic11 _ _ _ Shared02.fact324 fact8 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic60 _ _ _ fact9 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact11 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic60 _ _ _ Shared02.fact331 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact12 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ Shared02.fact325 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact13 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic33 _ _ _ _ Shared02.fact324 Shared02.fact328 fact5 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact14 : ¬(FirstCountableTopology (sp4)) :=
  propLogic60 _ _ _ fact13 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact15 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact16 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic46 _ _ _ Shared02.fact329 fact15 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact17 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic60 _ _ _ fact16 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact18 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic1 _ _ Shared02.fact324 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact19 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic191 _ _ _ fact1 Shared02.fact330 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2))
private theorem fact20 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact21 : ¬(SequentialSpace (sp4)) :=
  propLogic60 _ _ _ fact20 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact22 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic82 _ _ _ _ _ Shared02.fact327 Shared02.fact324 Shared02.fact328 fact1 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4))
private theorem fact23 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic67 _ _ fact22 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact24 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic60 _ _ _ fact23 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact25 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic68 _ _ _ _ Shared02.fact324 Shared02.fact328 fact19 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact26 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic60 _ _ _ fact25 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact27 : ¬(SeqCompactSpace (sp4)) :=
  propLogic60 _ _ _ fact19 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact28 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic141 _ _ _ Shared01.fact260 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact29 : TopologyByExample.ContainsBetaNat (sp4) :=
  propLogic119 _ _ _ fact22 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact30 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic11 _ _ _ fact18 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact31 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic60 _ _ _ fact30 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact32 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic44 _ _ fact22 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact33 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 _ _ _ Shared02.fact328 fact32 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact34 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic60 _ _ _ fact33 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact35 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic60 _ _ _ fact32 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact36 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ Shared02.fact331 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact37 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic60 _ _ _ fact36 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact38 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic15 _ _ _ _ Shared02.fact324 Shared02.fact328 fact19 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic60 _ _ _ fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact40 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact41 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic87 _ _ _ Shared01.fact257 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact42 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact258 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h89 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h88 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic5 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) fact18 fact19 h89
  exact h88
private theorem fact44 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared02.fact324 Shared01.fact249 fact43 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact45 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic60 _ _ _ fact8 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact46 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact47 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact48 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic60 _ _ _ fact47 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact49 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic60 _ _ _ fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact50 : ¬(PreconnectedSpace (sp4)) :=
  have _h102 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  have h104 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h104
  have h105 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h105
  have _h103 : Nonempty (Circle × Circle) := inferInstance
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact51 : CompactSpace (sp4) :=
  propLogic118 _ _ _ Shared02.fact324 Shared01.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact52 : T2Space (sp4) :=
  propLogic118 _ _ _ Shared02.fact328 Shared01.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact53 : ¬(Finite (sp7)) :=
  propLogic60 _ _ _ Shared03.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact54 : ¬(Countable (sp7)) :=
  propLogic60 _ _ _ Shared03.fact241 («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact55 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic60 _ _ _ Shared03.fact236 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact56 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic118 _ _ _ Shared03.fact244 Shared01.fact265 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact57 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact263 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact58 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact259 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact59 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ Shared03.fact246 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact60 : ¬(FirstCountableTopology (sp7)) :=
  propLogic60 _ _ _ Shared03.fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact61 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact255 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact62 : ¬(SequentialSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact265 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact63 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact247 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact64 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact254 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact65 : ¬(SeqCompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact253 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact66 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic141 _ _ _ Shared01.fact260 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact67 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic119 _ _ _ Shared03.fact243 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact68 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact262 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact69 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact258 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact238 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact71 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact260 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact72 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic87 _ _ _ Shared01.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact74 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic60 _ _ _ Shared03.fact251 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact75 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic87 _ _ _ Shared01.fact258 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact76 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ Shared03.fact237 Shared01.fact249 Shared03.fact261 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact77 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact249 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact78 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact250 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact79 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic60 _ _ _ Shared03.fact245 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact80 : ¬(PreconnectedSpace (sp7)) :=
  have _h166 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  have h168 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h168
  have h169 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h169
  have _h167 : Nonempty (Circle × Circle) := inferInstance
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact81 : CompactSpace (sp7) :=
  propLogic118 _ _ _ Shared03.fact237 Shared01.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact82 : T2Space (sp7) :=
  propLogic118 _ _ _ Shared03.fact240 Shared01.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact83 : ¬(Finite (sp6)) :=
  propLogic60 _ _ _ Shared03.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact84 : ¬(Countable (sp6)) :=
  propLogic60 _ _ _ Shared03.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact85 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ fact5 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact86 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic87 _ _ _ Shared02.fact335 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact87 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic87 _ _ _ fact9 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact88 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic87 _ _ _ Shared02.fact331 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact89 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared02.fact325 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact90 : ¬(FirstCountableTopology (sp6)) :=
  propLogic87 _ _ _ fact13 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact91 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic87 _ _ _ fact16 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact92 : ¬(SequentialSpace (sp6)) :=
  propLogic87 _ _ _ fact20 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact93 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic87 _ _ _ fact23 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact94 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic87 _ _ _ fact25 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact95 : ¬(SeqCompactSpace (sp6)) :=
  propLogic87 _ _ _ fact19 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact96 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic119 _ _ _ Shared03.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact97 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic141 _ _ _ fact22 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact98 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic87 _ _ _ fact30 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact99 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic87 _ _ _ fact33 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact100 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic87 _ _ _ fact32 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact101 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic87 _ _ _ fact36 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact122 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact103 : ZeroDimensionalSpace (sp6) :=
  propLogic118 _ _ _ Shared03.fact132 Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact104 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic60 _ _ _ Shared03.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact105 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic60 _ _ _ Shared03.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact106 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact79 Shared02.fact324 fact43 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact107 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic87 _ _ _ fact8 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact108 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic87 _ _ _ fact47 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact109 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic87 _ _ _ fact46 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact110 : ¬(PreconnectedSpace (sp6)) :=
  have _h230 : Nonempty (ℕ → Bool) := inferInstance
  have _h231 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact111 : CompactSpace (sp6) :=
  propLogic118 _ _ _ Shared03.fact79 Shared02.fact324 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact112 : T2Space (sp6) :=
  propLogic118 _ _ _ Shared03.fact107 Shared02.fact328 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact113 : ¬(Finite (sp8)) :=
  propLogic60 _ _ _ Shared03.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact114 : ¬(Countable (sp8)) :=
  propLogic60 _ _ _ Shared03.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact115 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared03.fact236 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact116 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic118 _ _ _ Shared03.fact131 Shared03.fact244 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact117 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact263 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact118 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact259 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact119 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared03.fact246 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact120 : ¬(FirstCountableTopology (sp8)) :=
  propLogic87 _ _ _ Shared03.fact252 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact121 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact255 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact122 : ¬(SequentialSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact265 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact123 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact247 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact124 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact254 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact125 : ¬(SeqCompactSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact253 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact126 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic119 _ _ _ Shared03.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact127 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic141 _ _ _ Shared03.fact243 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact128 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact262 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact129 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact258 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact130 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact238 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact131 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact260 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic60 _ _ _ Shared03.fact122 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact133 : ZeroDimensionalSpace (sp8) :=
  propLogic118 _ _ _ Shared03.fact132 Shared03.fact266 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact134 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic60 _ _ _ Shared03.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact135 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic60 _ _ _ Shared03.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact136 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic142 _ _ _ _ _ Shared03.fact79 Shared03.fact237 Shared03.fact261 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact137 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact249 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact138 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact250 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact139 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic87 _ _ _ Shared03.fact245 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact140 : ¬(PreconnectedSpace (sp8)) :=
  have _h292 : Nonempty (ℕ → Bool) := inferInstance
  have _h293 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact141 : CompactSpace (sp8) :=
  propLogic118 _ _ _ Shared03.fact79 Shared03.fact237 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact142 : T2Space (sp8) :=
  propLogic118 _ _ _ Shared03.fact107 Shared03.fact240 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact143 : ¬(Finite (sp1)) :=
  propLogic97 _ _ _ Shared03.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact144 : ¬(Countable (sp1)) :=
  propLogic97 _ _ _ Shared03.fact241 («conditional_rule.sum-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact145 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic97 _ _ _ Shared03.fact236 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact146 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic95 _ _ _ Shared02.fact335 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact147 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact263 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact148 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact259 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact149 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ Shared03.fact246 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact150 : ¬(FirstCountableTopology (sp1)) :=
  propLogic97 _ _ _ Shared03.fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact151 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact255 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact152 : ¬(SequentialSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact265 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact153 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact247 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact154 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact254 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact155 : ¬(SeqCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact253 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact156 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  propLogic102 _ _ _ Shared03.fact257 Shared02.fact330 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact157 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic105 _ _ _ Shared03.fact243 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact158 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact262 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact159 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact258 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact160 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact238 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact161 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact260 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact162 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact264 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact163 : ZeroDimensionalSpace (sp1) :=
  propLogic99 _ _ _ Shared03.fact266 Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact164 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic97 _ _ _ Shared03.fact251 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact165 : TopologyByExample.FSpace (sp1) :=
  propLogic99 _ _ _ Shared03.fact239 Shared02.fact327 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact166 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic116 _ _ _ _ _ Shared03.fact237 Shared02.fact324 Shared03.fact261 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact249 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact250 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic97 _ _ _ Shared03.fact245 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact170 : ¬(PreconnectedSpace (sp1)) :=
  have _h354 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  have _h355 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic104 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact171 : CompactSpace (sp1) :=
  propLogic99 _ _ _ Shared03.fact237 Shared02.fact324 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact172 : T2Space (sp1) :=
  propLogic99 _ _ _ Shared03.fact240 Shared02.fact328 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact173 : ¬(PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic3 _ _ Shared02.fact325 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact174 : ¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic54 _ _ _ Shared02.fact326 fact173 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact175 : ¬(Finite (sp0)) :=
  have _h366 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h367 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared00.fact132 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact176 : ¬(Countable (sp0)) :=
  have _h370 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h371 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared00.fact125 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact177 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h374 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h375 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared02.fact260 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact178 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h378 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h379 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared02.fact259 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact179 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h382 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h383 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared00.fact140 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact180 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h386 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic22 _ _ Shared02.fact306 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact181 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h389 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic22 _ _ Shared02.fact293 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact182 : ¬(FirstCountableTopology (sp0)) :=
  have _h392 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic22 _ _ Shared02.fact267 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact183 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic27 _ _ _ Shared02.fact256 Shared01.fact213 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact184 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact185 : SequentialSpace (sp0) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact186 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic100 _ _ _ _ _ _ _ Shared02.fact257 Shared02.fact258 Shared02.fact300 Shared01.fact229 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact187 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact188 : SeqCompactSpace (sp0) :=
  propLogic27 _ _ _ Shared02.fact286 Shared01.fact246 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact189 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h407 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h408 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic105 _ _ _ Shared00.fact135 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact190 : T2Space (sp0) :=
  propLogic27 _ _ _ Shared02.fact258 Shared01.fact216 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact191 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic2 _ _ _ fact190 fact188 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact192 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h415 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic22 _ _ Shared02.fact268 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact193 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ Shared02.fact257 Shared00.fact142 Shared00.fact132 Shared01.fact244 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact194 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic8 _ _ _ fact190 fact193 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact195 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h422 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h423 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic106 _ _ _ Shared02.fact307 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h426 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h427 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic95 _ _ _ Shared01.fact231 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact197 : ZeroDimensionalSpace (sp0) :=
  propLogic27 _ _ _ Shared02.fact322 Shared01.fact218 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact198 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h432 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic22 _ _ Shared00.fact134 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact199 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h435 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h436 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic106 _ _ _ Shared00.fact136 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact200 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h439 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h440 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic107 _ _ _ _ _ Shared02.fact257 Shared02.fact309 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact201 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h443 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h444 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared00.fact131 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact202 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h447 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h448 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic95 _ _ _ Shared01.fact234 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact203 : ¬(PreconnectedSpace (sp0)) :=
  have _h451 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h452 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic97 _ _ _ Shared00.fact120 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact204 : CompactSpace (sp0) :=
  propLogic27 _ _ _ Shared02.fact257 Shared01.fact214 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact205 : ¬(Finite (sp5)) :=
  have _h457 : Nonempty (ℕ → Bool) := inferInstance
  have _h458 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic60 _ _ _ Shared03.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact206 : ¬(Countable (sp5)) :=
  have _h461 : Nonempty (ℕ → Bool) := inferInstance
  have _h462 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic60 _ _ _ Shared03.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact207 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic50 _ _ _ Shared03.fact76 Shared01.fact212 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact208 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic50 _ _ _ Shared03.fact131 Shared01.fact247 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact209 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h469 : Nonempty (ℕ → Bool) := inferInstance
  have _h470 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic87 _ _ _ Shared01.fact242 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact210 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h473 : Nonempty (ℕ → Bool) := inferInstance
  propLogic22 _ _ Shared01.fact225 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact211 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h476 : Nonempty (ℕ → Bool) := inferInstance
  propLogic22 _ _ Shared01.fact224 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact212 : ¬(FirstCountableTopology (sp5)) :=
  have _h479 : Nonempty (ℕ → Bool) := inferInstance
  propLogic22 _ _ Shared01.fact219 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact213 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic50 _ _ _ Shared03.fact93 Shared01.fact213 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact214 : FrechetUrysohnSpace (sp5) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact215 : SequentialSpace (sp5) :=
  propLogic61 _ _ _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact107 Shared03.fact117 Shared01.fact228 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact216 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic56 _ _ _ _ _ _ _ Shared03.fact79 Shared03.fact107 Shared03.fact101 Shared01.fact229 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact217 : TopologyByExample.RadialSpace (sp5) :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact218 : SeqCompactSpace (sp5) :=
  propLogic50 _ _ _ Shared03.fact110 Shared01.fact246 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact219 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h494 : Nonempty (ℕ → Bool) := inferInstance
  have _h495 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic119 _ _ _ Shared03.fact114 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact220 : T2Space (sp5) :=
  propLogic50 _ _ _ Shared03.fact107 Shared01.fact216 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact221 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic2 _ _ _ fact220 fact218 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact222 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h502 : Nonempty (ℕ → Bool) := inferInstance
  propLogic22 _ _ Shared01.fact244 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact223 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic53 _ _ _ _ _ _ _ _ _ Shared01.fact244 Shared03.fact125 Shared03.fact117 Shared03.fact102 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact224 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic8 _ _ _ fact220 fact223 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact225 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h509 : Nonempty (ℕ → Bool) := inferInstance
  have _h510 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic57 _ _ _ Shared01.fact241 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact226 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h513 : Nonempty (ℕ → Bool) := inferInstance
  have _h514 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic60 _ _ _ Shared03.fact122 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact227 : ZeroDimensionalSpace (sp5) :=
  propLogic50 _ _ _ Shared03.fact132 Shared01.fact218 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact228 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h519 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic22 _ _ Shared03.fact113 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact229 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h522 : Nonempty (ℕ → Bool) := inferInstance
  have _h523 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic160 _ _ _ Shared03.fact115 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact230 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h526 : Nonempty (ℕ → Bool) := inferInstance
  have _h527 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic59 _ _ _ _ _ Shared01.fact214 Shared01.fact243 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact231 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h530 : Nonempty (ℕ → Bool) := inferInstance
  have _h531 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic87 _ _ _ Shared01.fact233 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact232 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h534 : Nonempty (ℕ → Bool) := inferInstance
  have _h535 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic87 _ _ _ Shared01.fact234 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact233 : ¬(PreconnectedSpace (sp5)) :=
  have _h538 : Nonempty (ℕ → Bool) := inferInstance
  have _h539 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic60 _ _ _ Shared03.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact234 : CompactSpace (sp5) :=
  propLogic50 _ _ _ Shared03.fact79 Shared01.fact214 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact235 : ¬(SecondCountableTopology (sp3)) :=
  propLogic74 _ _ fact0 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact236 : ¬(Finite (sp3)) :=
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact237 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic62 _ _ Shared02.fact331 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact238 : ¬(Countable (sp3)) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact239 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic62 _ _ fact5 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact240 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic62 _ _ Shared02.fact335 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact241 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic74 _ _ fact9 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact242 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ Shared02.fact325 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact243 : ¬(FirstCountableTopology (sp3)) :=
  propLogic62 _ _ fact13 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact244 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic74 _ _ fact16 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact245 : ¬(SequentialSpace (sp3)) :=
  propLogic62 _ _ fact20 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact246 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic163 _ _ _ _ Shared02.fact324 Shared02.fact328 fact23 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact247 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic74 _ _ fact23 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact248 : ¬(SeqCompactSpace (sp3)) :=
  propLogic62 _ _ fact19 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact249 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h572 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic20 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact250 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic51 _ _ fact22 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact251 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic62 _ _ fact30 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact252 : T2Space (sp3) :=
  propLogic1 _ _ Shared02.fact328 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact253 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic74 _ _ fact32 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact254 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic8 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact255 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic62 _ _ fact36 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact256 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h587 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic104 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h590 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic104 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact258 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h594 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic104 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact259 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic4 _ _ fact258 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact260 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic74 _ _ fact1 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact261 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic74 _ _ fact8 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact262 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic62 _ _ fact47 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact263 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic62 _ _ fact46 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact264 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic20 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact265 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact266 : CompactSpace (sp3) :=
  have _h610 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic1 _ _ Shared02.fact324 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact267 : ¬(SecondCountableTopology (sp2)) :=
  propLogic74 _ _ Shared01.fact220 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact268 : ¬(Finite (sp2)) :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact269 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact225 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact270 : ¬(Countable (sp2)) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact271 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic51 _ _ Shared01.fact212 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact272 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic51 _ _ Shared01.fact247 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact242 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact274 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ Shared01.fact224 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact275 : ¬(FirstCountableTopology (sp2)) :=
  propLogic62 _ _ Shared01.fact219 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact276 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic51 _ _ Shared01.fact213 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact277 : FrechetUrysohnSpace (sp2) :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2)))
private theorem fact278 : SequentialSpace (sp2) :=
  propLogic51 _ _ Shared01.fact228 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact279 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic94 _ _ _ _ Shared01.fact214 Shared01.fact216 Shared01.fact229 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact280 : TopologyByExample.RadialSpace (sp2) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact281 : SeqCompactSpace (sp2) :=
  propLogic51 _ _ Shared01.fact246 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact282 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h643 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic20 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact283 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic62 _ _ Shared01.fact223 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact284 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact244 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact285 : T2Space (sp2) :=
  propLogic1 _ _ Shared01.fact216 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact286 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic22 _ _ Shared01.fact244 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact287 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic8 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact288 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact241 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact289 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h658 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic104 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h661 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic104 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact291 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h665 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic104 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact292 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)))
private theorem fact293 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic74 _ _ Shared01.fact237 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact294 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic74 _ _ Shared01.fact233 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact295 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic62 _ _ Shared01.fact234 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact296 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic20 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact297 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact298 : CompactSpace (sp2) :=
  have _h679 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ Shared01.fact214 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0000000000000110000000000000: sum(stone-cech-uncountable, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) := ⟨fact2, fact4, fact6, fact7, fact10, fact11, fact12, fact14, fact17, fact21, fact24, fact26, fact27, fact28, fact29, fact31, fact34, fact35, fact37, fact39, fact40, fact41, fact42, fact44, fact45, fact48, fact49, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) = (fun i ↦ (24576 : Nat).testBit i.val) :=
  Core.mk_realises 24576 (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact14) (dec_false fact17) (dec_false fact21) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact51, fact52⟩, realises17⟩
-- 0001000000000110000000000000: sum(stone-cech-remainder, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) := ⟨fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) = (fun i ↦ (24584 : Nat).testBit i.val) :=
  Core.mk_realises 24584 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), inferInstance, ⟨fact81, fact82⟩, realises18⟩
-- 0000000000000110000010000000: sum(cantor-set, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  Core.mk_realises 1073152 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact111, fact112⟩, realises48⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact141, fact142⟩, realises49⟩
-- 0000000000000010000010100000: sum(stone-cech-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  Core.mk_realises 5259264 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact171, fact172⟩, realises75⟩
-- 0000000000000010000011100000: stone-cech-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Countable TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space)) := ⟨fact1, fact3, fact5, Shared02.fact335, fact9, Shared02.fact331, Shared02.fact325, fact13, fact16, fact20, fact23, fact25, fact19, Shared02.fact330, fact22, fact30, fact33, fact32, fact36, fact38, Shared02.fact336, Shared02.fact326, Shared02.fact327, fact43, fact8, fact47, fact46, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.StoneCechUncountable.Space) = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  Core.mk_realises 7356416 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false Shared02.fact335) (dec_false fact9) (dec_false Shared02.fact331) (dec_false Shared02.fact325) (dec_false fact13) (dec_false fact16) (dec_false fact20) (dec_false fact23) (dec_false fact25) (dec_false fact19) (dec_false Shared02.fact330) (dec_true fact22) (dec_false fact30) (dec_false fact33) (dec_false fact32) (dec_false fact36) (dec_false fact38) (dec_true Shared02.fact336) (dec_true Shared02.fact326) (dec_true Shared02.fact327) (dec_false fact43) (dec_false fact8) (dec_false fact47) (dec_false fact46) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechUncountable.Space), inferInstance, ⟨Shared02.fact324, Shared02.fact328⟩, realises77⟩
-- 0000000011111100000010000010: product(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact184, fact185, fact186, fact187, fact188, fact189, fact191, fact192, fact194, fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact183, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  Core.mk_realises 68173568 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_true fact189) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact183) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact204, fact190⟩, realises103⟩
-- 0011000011111100000010000010: product(cantor-set, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact214, fact215, fact216, fact217, fact218, fact219, fact221, fact222, fact224, fact223, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact213, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  Core.mk_realises 68173580 (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_true fact219) (dec_false fact221) (dec_false fact222) (dec_false fact224) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact213) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact234, fact220⟩, realises104⟩
-- 0011000011111100110010000010: todorcevic-corson-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space)) := ⟨Shared01.fact237, Shared01.fact226, Shared01.fact212, Shared01.fact247, Shared01.fact242, Shared01.fact225, Shared01.fact224, Shared01.fact219, Shared01.fact227, Shared01.fact228, Shared01.fact229, Shared01.fact245, Shared01.fact246, Shared01.fact240, Shared01.fact223, Shared01.fact244, Shared01.fact215, Shared01.fact217, Shared01.fact241, Shared01.fact231, Shared01.fact218, Shared01.fact236, Shared01.fact238, Shared01.fact243, Shared01.fact233, Shared01.fact234, Shared01.fact213, Shared01.fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (TopologyByExample.TodorcevicCorsonCompact.Space) = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  Core.mk_realises 68370188 (dec_false Shared01.fact237) (dec_false Shared01.fact226) (dec_true Shared01.fact212) (dec_true Shared01.fact247) (dec_false Shared01.fact242) (dec_false Shared01.fact225) (dec_false Shared01.fact224) (dec_false Shared01.fact219) (dec_true Shared01.fact227) (dec_true Shared01.fact228) (dec_true Shared01.fact229) (dec_true Shared01.fact245) (dec_true Shared01.fact246) (dec_true Shared01.fact240) (dec_false Shared01.fact223) (dec_false Shared01.fact244) (dec_true Shared01.fact215) (dec_true Shared01.fact217) (dec_false Shared01.fact241) (dec_false Shared01.fact231) (dec_true Shared01.fact218) (dec_false Shared01.fact236) (dec_false Shared01.fact238) (dec_false Shared01.fact243) (dec_false Shared01.fact233) (dec_false Shared01.fact234) (dec_true Shared01.fact213) (dec_false Shared01.fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TodorcevicCorsonCompact.Space), inferInstance, ⟨Shared01.fact214, Shared01.fact216⟩, realises107⟩
-- 0000000000000110000000000001: uniform-cone(stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) := ⟨fact236, fact238, fact239, fact240, fact241, fact237, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact254, fact253, fact255, fact256, fact257, fact259, fact258, fact260, fact261, fact262, fact263, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  Core.mk_realises 134242304 (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact237) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_false fact254) (dec_false fact253) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact259) (dec_false fact258) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact266, fact252⟩, realises147⟩
-- 0011000011111100000000000011: uniform-cone(todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) := ⟨fact268, fact270, fact271, fact272, fact273, fact269, fact274, fact275, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact287, fact286, fact288, fact289, fact290, fact292, fact291, fact293, fact294, fact295, fact276, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  Core.mk_realises 201342732 (dec_false fact268) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact269) (dec_false fact274) (dec_false fact275) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact287) (dec_false fact286) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact276) (dec_true fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact298, fact285⟩, realises168⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
