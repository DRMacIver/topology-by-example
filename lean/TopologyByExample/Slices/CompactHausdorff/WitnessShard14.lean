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
import TopologyByExample.Spaces.PowerCardinalities
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
  propLogic5 _ _ Shared01.fact211 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact1 : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact2 : ¬(Finite (sp4)) :=
  propLogic91 _ _ _ fact1 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact3 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic91 _ _ _ Shared01.fact207 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact4 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact3 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact5 : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ _ Shared01.fact200 Shared01.fact204 Shared01.fact211 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h3 := h3))
private theorem fact6 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic91 _ _ _ fact5 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact7 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic91 _ _ _ Shared01.fact211 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact8 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic11 _ _ Shared01.fact201 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact9 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic17 _ _ _ Shared01.fact200 fact8 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact10 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ fact9 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact11 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ Shared01.fact201 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact12 : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic15 _ _ _ _ Shared01.fact200 Shared01.fact204 fact5 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact13 : ¬(FirstCountableTopology (sp4)) :=
  propLogic91 _ _ _ fact12 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact14 : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact15 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic31 _ _ _ Shared01.fact205 fact14 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact16 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic91 _ _ _ fact15 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact17 : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic1 _ _ Shared01.fact200 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact18 : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic190 _ _ _ fact1 Shared01.fact206 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2))
private theorem fact19 : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic21 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact20 : ¬(SequentialSpace (sp4)) :=
  propLogic91 _ _ _ fact19 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact21 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogic37 _ _ _ _ _ Shared01.fact203 Shared01.fact200 Shared01.fact204 fact1 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4))
private theorem fact22 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic38 _ _ fact21 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact23 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic91 _ _ _ fact22 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact24 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic39 _ _ _ _ Shared01.fact200 Shared01.fact204 fact18 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact25 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic91 _ _ _ fact24 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact26 : ¬(SeqCompactSpace (sp4)) :=
  propLogic91 _ _ _ fact18 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact27 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h57 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h58 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic191 _ _ Shared01.fact100 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
private theorem fact28 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic122 _ _ _ fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact29 : TopologyByExample.ContainsBetaNat (sp4) :=
  propLogic98 _ _ _ fact21 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact30 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic17 _ _ _ fact17 fact12 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact31 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic91 _ _ _ fact30 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact32 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic29 _ _ fact21 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact33 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic24 _ _ _ Shared01.fact204 fact32 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact34 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic91 _ _ _ fact33 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact35 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic91 _ _ _ fact32 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact36 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 _ _ Shared01.fact207 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact37 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic91 _ _ _ fact36 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact38 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic44 _ _ _ _ Shared01.fact200 Shared01.fact204 fact18 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic91 _ _ _ fact38 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact40 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h85 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h86 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic148 _ _ Shared01.fact113 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic96 _ _ _ fact40 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact42 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h91 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic76 _ _ Shared01.fact99 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact43 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic96 _ _ _ fact42 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact44 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h96 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h97 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic192 _ _ Shared01.fact101 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
private theorem fact45 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic96 _ _ _ fact44 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact46 : CompactSpace (Circle × Circle) :=
  propLogic147 _ _ Shared01.fact71 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h104 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) → (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)
  have h103 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic21 (CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) fact17 fact18 h104
  exact h103
private theorem fact48 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ Shared01.fact200 fact46 fact47 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact49 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic91 _ _ _ fact8 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact50 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact51 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic11 _ _ fact50 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic91 _ _ _ fact51 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact53 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic91 _ _ _ fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact54 : ¬(PreconnectedSpace (sp4)) :=
  have _h117 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  have h119 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h119
  have h120 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h120
  have _h118 : Nonempty (Circle × Circle) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact55 : CompactSpace (sp4) :=
  propLogic92 _ _ _ Shared01.fact200 fact46 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact56 : T2Space (Circle × Circle) :=
  propLogic147 _ _ Shared01.fact73 Shared01.fact73 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact57 : T2Space (sp4) :=
  propLogic92 _ _ _ Shared01.fact204 fact56 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechUncountable.Space)) (Y := (Circle × Circle)))
private theorem fact58 : ¬(Finite (sp7)) :=
  propLogic91 _ _ _ Shared00.fact157 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact59 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact174 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact60 : ¬(Countable (sp7)) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact61 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic91 _ _ _ Shared00.fact151 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact62 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic147 _ _ Shared01.fact112 Shared01.fact112 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact63 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic92 _ _ _ Shared00.fact159 fact62 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact178 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact65 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ _ Shared00.fact161 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact66 : ¬(FirstCountableTopology (sp7)) :=
  propLogic91 _ _ _ Shared00.fact167 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact67 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact170 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact68 : ¬(SequentialSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact180 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact69 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact162 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact70 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact169 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact71 : ¬(SeqCompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact168 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact72 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic122 _ _ _ fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact73 : TopologyByExample.ContainsBetaNat (sp7) :=
  propLogic98 _ _ _ Shared00.fact158 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact74 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact177 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact75 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact173 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact76 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact153 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact77 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact175 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact78 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact179 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic96 _ _ _ fact40 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact80 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic91 _ _ _ Shared00.fact166 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact81 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic96 _ _ _ fact44 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact82 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ Shared00.fact152 fact46 Shared00.fact176 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact83 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact164 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact84 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact165 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact85 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic91 _ _ _ Shared00.fact160 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact86 : ¬(PreconnectedSpace (sp7)) :=
  have _h185 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  have h187 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h187
  have h188 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h188
  have _h186 : Nonempty (Circle × Circle) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact87 : CompactSpace (sp7) :=
  propLogic92 _ _ _ Shared00.fact152 fact46 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact88 : T2Space (sp7) :=
  propLogic92 _ _ _ Shared00.fact155 fact56 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (Circle × Circle)))
private theorem fact89 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact90 : ¬(Finite (ℕ → Bool)) :=
  propLogic11 _ _ fact89 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact91 : ¬(Finite (sp6)) :=
  propLogic91 _ _ _ fact90 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact92 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact207 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact93 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact94 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ fact5 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact95 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic96 _ _ _ Shared01.fact211 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic96 _ _ _ fact9 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact97 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared01.fact201 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact98 : ¬(FirstCountableTopology (sp6)) :=
  propLogic96 _ _ _ fact12 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact99 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic96 _ _ _ fact15 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact100 : ¬(SequentialSpace (sp6)) :=
  propLogic96 _ _ _ fact19 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact101 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic96 _ _ _ fact22 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact102 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic96 _ _ _ fact24 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact103 : ¬(SeqCompactSpace (sp6)) :=
  propLogic96 _ _ _ fact18 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact104 : SeqCompactSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact169 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact105 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic13 _ _ _ fact104 fact90 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact106 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic98 _ _ _ fact105 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact107 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic122 _ _ _ fact21 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact108 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic96 _ _ _ fact30 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact109 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic96 _ _ _ fact33 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact110 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic96 _ _ _ fact32 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact111 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic96 _ _ _ fact36 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact112 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic84 _ _ Shared02.fact154 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact113 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic91 _ _ _ fact112 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact114 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact152 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact115 : ZeroDimensionalSpace (sp6) :=
  propLogic92 _ _ _ fact114 Shared01.fact212 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact116 : T2Space (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact170 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact117 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact104 fact90 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact118 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic6 _ _ _ fact116 fact117 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact119 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic91 _ _ _ fact118 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact120 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact153 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact121 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ _ fact120 fact116 fact105 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact122 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic91 _ _ _ fact121 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact123 : CompactSpace (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact150 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact124 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ fact123 Shared01.fact200 fact47 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact125 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic96 _ _ _ fact8 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact126 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic96 _ _ _ fact51 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact127 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic96 _ _ _ fact50 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact128 : ¬(PreconnectedSpace (sp6)) :=
  have _h271 : Nonempty (ℕ → Bool) := inferInstance
  have _h272 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact129 : CompactSpace (sp6) :=
  propLogic92 _ _ _ fact123 Shared01.fact200 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact130 : T2Space (sp6) :=
  propLogic92 _ _ _ fact116 Shared01.fact204 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact131 : ¬(Finite (sp8)) :=
  propLogic91 _ _ _ fact90 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact132 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact174 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact133 : ¬(Countable (sp8)) :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp8)))
private theorem fact134 : ¬(Cardinal.mk (sp8) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared00.fact151 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact135 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic92 _ _ _ fact135 Shared00.fact159 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact178 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact138 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared00.fact161 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact139 : ¬(FirstCountableTopology (sp8)) :=
  propLogic96 _ _ _ Shared00.fact167 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact140 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact170 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact141 : ¬(SequentialSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact180 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact142 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact162 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact143 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact169 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact144 : ¬(SeqCompactSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact168 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact145 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic98 _ _ _ fact105 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact146 : TopologyByExample.ContainsBetaNat (sp8) :=
  propLogic122 _ _ _ Shared00.fact158 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact147 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact177 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact148 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact173 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact149 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact153 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact150 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact175 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact151 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic91 _ _ _ fact112 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact152 : ZeroDimensionalSpace (sp8) :=
  propLogic92 _ _ _ fact114 Shared00.fact181 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact153 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic91 _ _ _ fact118 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact154 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic91 _ _ _ fact121 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact155 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ fact123 Shared00.fact152 Shared00.fact176 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact156 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact164 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact157 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact165 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact158 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact160 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact159 : ¬(PreconnectedSpace (sp8)) :=
  have _h335 : Nonempty (ℕ → Bool) := inferInstance
  have _h336 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact160 : CompactSpace (sp8) :=
  propLogic92 _ _ _ fact123 Shared00.fact152 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact161 : T2Space (sp8) :=
  propLogic92 _ _ _ fact116 Shared00.fact155 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.StoneCechRemainder)))
private theorem fact162 : ¬(Finite (sp1)) :=
  propLogic64 _ _ _ Shared00.fact157 («conditional_rule.sum-finite» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact163 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact174 («conditional_rule.sum-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact164 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact163 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact165 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic64 _ _ _ Shared00.fact151 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact166 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic62 _ _ _ Shared01.fact211 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact178 («conditional_rule.sum-metrizable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact168 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared00.fact161 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact169 : ¬(FirstCountableTopology (sp1)) :=
  propLogic64 _ _ _ Shared00.fact167 («conditional_rule.sum-first-countable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact170 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact170 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact171 : ¬(SequentialSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact180 («conditional_rule.sum-sequential» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact172 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact162 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact173 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact169 («conditional_rule.sum-radial» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact174 : ¬(SeqCompactSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact168 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact175 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  propLogic69 _ _ _ Shared00.fact172 Shared01.fact206 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact176 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic73 _ _ _ Shared00.fact158 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact177 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact177 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact178 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact173 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact179 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact153 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact180 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact175 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact181 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact179 («conditional_rule.sum-scattered» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact182 : ZeroDimensionalSpace (sp1) :=
  propLogic66 _ _ _ Shared00.fact181 Shared01.fact212 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact183 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic64 _ _ _ Shared00.fact166 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact184 : TopologyByExample.FSpace (sp1) :=
  propLogic66 _ _ _ Shared00.fact154 Shared01.fact203 («conditional_rule.sum-f-space» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact185 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic88 _ _ _ _ _ Shared00.fact152 Shared01.fact200 Shared00.fact176 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact186 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact164 («conditional_rule.sum-dyadic» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact187 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact165 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact188 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic64 _ _ _ Shared00.fact160 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact189 : ¬(PreconnectedSpace (sp1)) :=
  have _h397 : Nonempty TopologyByExample.StoneCechRemainder := inferInstance
  have _h398 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact190 : CompactSpace (sp1) :=
  propLogic66 _ _ _ Shared00.fact152 Shared01.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact191 : T2Space (sp1) :=
  propLogic66 _ _ _ Shared00.fact155 Shared01.fact204 («conditional_rule.sum-t2» (X := (TopologyByExample.StoneCechRemainder)) (Y := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact192 : ¬(Countable TopologyByExample.StoneCechUncountable.Space) :=
  propLogic5 _ _ Shared01.fact207 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact193 : ¬(PreirreducibleSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic11 _ _ Shared01.fact201 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact194 : ¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic56 _ _ _ Shared01.fact202 fact193 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact195 : ¬(SecondCountableTopology (sp0)) :=
  have _h412 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ Shared00.fact12 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact196 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact195 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact197 : ¬(Countable (sp0)) :=
  have _h416 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h417 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic64 _ _ _ Shared00.fact19 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact198 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  have _h420 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h421 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic64 _ _ _ Shared00.fact5 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact199 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  have _h424 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h425 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic64 _ _ _ Shared00.fact4 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact200 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h428 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h429 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic64 _ _ _ Shared00.fact34 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact201 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h432 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ Shared00.fact18 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact202 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h435 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ Shared00.fact21 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact203 : ¬(FirstCountableTopology (sp0)) :=
  have _h438 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ Shared00.fact31 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact204 : TopologyByExample.CorsonCompactSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact1 Shared00.fact183 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact205 : FrechetUrysohnSpace (sp0) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp0)))
private theorem fact206 : SequentialSpace (sp0) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp0)))
private theorem fact207 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic67 _ _ _ _ _ _ _ Shared00.fact2 Shared00.fact3 Shared00.fact23 Shared00.fact199 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact208 : TopologyByExample.RadialSpace (sp0) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact209 : SeqCompactSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact20 Shared00.fact216 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact210 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h453 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h454 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic73 _ _ _ Shared00.fact29 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact211 : T2Space (sp0) :=
  propLogic3 _ _ _ Shared00.fact3 Shared00.fact186 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact212 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic50 _ _ _ fact211 fact209 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact213 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h461 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ Shared00.fact35 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact214 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic155 _ _ _ _ _ _ _ _ _ Shared00.fact2 Shared00.fact36 Shared00.fact26 Shared00.fact214 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact215 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic24 _ _ _ fact211 fact214 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp0)))
private theorem fact216 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h468 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h469 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic74 _ _ _ Shared00.fact32 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact217 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h472 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h473 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic62 _ _ _ Shared00.fact201 («conditional_rule.product-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact218 : ZeroDimensionalSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact10 Shared00.fact188 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact219 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h478 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ Shared00.fact28 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact220 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h481 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h482 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic74 _ _ _ Shared00.fact30 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact221 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h485 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h486 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic75 _ _ _ _ _ Shared00.fact2 Shared00.fact33 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact222 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h489 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h490 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic64 _ _ _ Shared00.fact25 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact223 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h493 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h494 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic62 _ _ _ Shared00.fact204 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact224 : ¬(PreconnectedSpace (sp0)) :=
  have _h497 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h498 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic64 _ _ _ Shared00.fact14 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact225 : CompactSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact2 Shared00.fact184 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact226 : ¬(SecondCountableTopology (sp5)) :=
  have _h504 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact190 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact227 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact228 : ¬(Countable (sp5)) :=
  have _h508 : Nonempty (ℕ → Bool) := inferInstance
  have _h509 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic91 _ _ _ fact89 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact229 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact230 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact229 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact231 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic143 _ _ _ fact230 Shared00.fact182 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h1 := h1) (h2 := h2))
private theorem fact232 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic143 _ _ _ fact135 Shared00.fact217 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact233 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h518 : Nonempty (ℕ → Bool) := inferInstance
  have _h519 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic96 _ _ _ Shared00.fact212 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact234 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h522 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact195 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact235 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h525 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact194 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact236 : ¬(FirstCountableTopology (sp5)) :=
  have _h528 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact189 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact237 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact158 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact238 : TopologyByExample.CorsonCompactSpace (sp5) :=
  propLogic143 _ _ _ fact237 Shared00.fact183 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact239 : FrechetUrysohnSpace (sp5) :=
  propLogic1 _ _ fact238 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp5)))
private theorem fact240 : FirstCountableTopology (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact165 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact241 : SequentialSpace (sp5) :=
  propLogic157 _ _ _ _ _ _ _ _ _ fact123 fact116 fact240 Shared00.fact198 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact242 : SecondCountableTopology (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact164 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact243 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact244 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact245 : TopologyByExample.CountablyTightSpace (sp5) :=
  propLogic159 _ _ _ _ _ _ _ fact123 fact116 fact244 Shared00.fact199 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact246 : TopologyByExample.RadialSpace (sp5) :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact247 : SeqCompactSpace (sp5) :=
  propLogic143 _ _ _ fact104 Shared00.fact216 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact248 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h553 : Nonempty (ℕ → Bool) := inferInstance
  have _h554 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic98 _ _ _ fact105 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact249 : T2Space (sp5) :=
  propLogic143 _ _ _ fact116 Shared00.fact186 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact250 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic50 _ _ _ fact249 fact247 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact251 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h561 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ Shared00.fact214 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact252 : T1Space (ℕ → Bool) :=
  propLogic80 _ _ Shared02.fact171 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact253 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic84 _ _ Shared02.fact154 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact254 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic85 _ _ _ _ _ _ _ _ _ Shared00.fact214 fact252 fact240 fact253 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact255 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic24 _ _ _ fact249 fact254 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp5)))
private theorem fact256 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h572 : Nonempty (ℕ → Bool) := inferInstance
  have _h573 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic145 _ _ _ Shared00.fact211 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact257 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h576 : Nonempty (ℕ → Bool) := inferInstance
  have _h577 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic91 _ _ _ fact112 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact258 : ZeroDimensionalSpace (sp5) :=
  propLogic143 _ _ _ fact114 Shared00.fact188 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact259 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h582 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic70 _ _ fact118 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact260 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h585 : Nonempty (ℕ → Bool) := inferInstance
  have _h586 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic146 _ _ _ fact121 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact261 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h589 : Nonempty (ℕ → Bool) := inferInstance
  have _h590 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic152 _ _ _ _ _ Shared00.fact184 Shared00.fact213 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact262 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h593 : Nonempty (ℕ → Bool) := inferInstance
  have _h594 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic96 _ _ _ Shared00.fact203 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact263 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h597 : Nonempty (ℕ → Bool) := inferInstance
  have _h598 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic96 _ _ _ Shared00.fact204 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact264 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic90 _ _ Shared02.fact155 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact265 : ¬(PreconnectedSpace (sp5)) :=
  have _h603 : Nonempty (ℕ → Bool) := inferInstance
  have _h604 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic91 _ _ _ fact264 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact266 : CompactSpace (sp5) :=
  propLogic143 _ _ _ fact123 Shared00.fact184 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact267 : ¬(SecondCountableTopology (sp3)) :=
  propLogic76 _ _ fact0 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact268 : ¬(Finite (sp3)) :=
  propLogic5 _ _ fact267 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact269 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic90 _ _ Shared01.fact207 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact270 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact269 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact271 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic90 _ _ fact5 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact272 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic90 _ _ Shared01.fact211 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic76 _ _ fact9 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact274 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic90 _ _ Shared01.fact201 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact275 : ¬(FirstCountableTopology (sp3)) :=
  propLogic90 _ _ fact12 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact276 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic76 _ _ fact15 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact277 : ¬(SequentialSpace (sp3)) :=
  propLogic90 _ _ fact19 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact278 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic154 _ _ _ _ Shared01.fact200 Shared01.fact204 fact22 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact279 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic76 _ _ fact22 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact280 : ¬(SeqCompactSpace (sp3)) :=
  propLogic90 _ _ fact18 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact281 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h637 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic93 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact282 : TopologyByExample.ContainsBetaNat (sp3) :=
  propLogic80 _ _ fact21 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact283 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic90 _ _ fact30 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact284 : T2Space (sp3) :=
  propLogic1 _ _ Shared01.fact204 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact285 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic76 _ _ fact32 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact286 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic24 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact287 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic90 _ _ fact36 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h652 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h655 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact290 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h659 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact291 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp3)))
private theorem fact292 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic76 _ _ fact1 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact293 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic76 _ _ fact8 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact294 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic90 _ _ fact51 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact295 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic90 _ _ fact50 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact296 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic93 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact297 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact298 : CompactSpace (sp3) :=
  have _h675 : Nonempty TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.nonempty
  propLogic1 _ _ Shared01.fact200 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
private theorem fact299 : ¬(SecondCountableTopology (sp2)) :=
  propLogic76 _ _ Shared00.fact190 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact300 : ¬(Finite (sp2)) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp2)))
private theorem fact301 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic90 _ _ Shared00.fact195 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact302 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact301 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact303 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic80 _ _ Shared00.fact182 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact304 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic80 _ _ Shared00.fact217 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact305 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic76 _ _ Shared00.fact212 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact306 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic90 _ _ Shared00.fact194 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact307 : ¬(FirstCountableTopology (sp2)) :=
  propLogic90 _ _ Shared00.fact189 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact308 : TopologyByExample.CorsonCompactSpace (sp2) :=
  propLogic80 _ _ Shared00.fact183 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact309 : FrechetUrysohnSpace (sp2) :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp2)))
private theorem fact310 : SequentialSpace (sp2) :=
  propLogic80 _ _ Shared00.fact198 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact311 : TopologyByExample.CountablyTightSpace (sp2) :=
  propLogic162 _ _ _ _ Shared00.fact184 Shared00.fact186 Shared00.fact199 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact312 : TopologyByExample.RadialSpace (sp2) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp2)))
private theorem fact313 : SeqCompactSpace (sp2) :=
  propLogic80 _ _ Shared00.fact216 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact314 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  have _h708 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic93 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact315 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic90 _ _ Shared00.fact193 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact316 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic90 _ _ Shared00.fact214 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact317 : T2Space (sp2) :=
  propLogic1 _ _ Shared00.fact186 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact318 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic70 _ _ Shared00.fact214 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact319 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic24 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp2)))
private theorem fact320 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic90 _ _ Shared00.fact211 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  have _h723 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h726 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact323 : ¬(TopologyByExample.FSpace (sp2)) :=
  have _h730 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact324 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp2)))
private theorem fact325 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic76 _ _ Shared00.fact207 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact326 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic76 _ _ Shared00.fact203 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact327 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic90 _ _ Shared00.fact204 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact328 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic93 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
private theorem fact329 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact330 : CompactSpace (sp2) :=
  have _h744 : Nonempty TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.nonempty
  propLogic1 _ _ Shared00.fact184 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
-- 0000000000000110000000000000: sum(stone-cech-uncountable, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)))) := ⟨fact2, fact4, fact6, fact7, fact10, fact3, fact11, fact13, fact16, fact20, fact23, fact25, fact26, fact28, fact29, fact31, fact34, fact35, fact37, fact39, fact41, fact43, fact45, fact48, fact49, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)) = (fun i ↦ (24576 : Nat).testBit i.val) :=
  Core.mk_realises 24576 (dec_false fact2) (dec_false fact4) (dec_false fact6) (dec_false fact7) (dec_false fact10) (dec_false fact3) (dec_false fact11) (dec_false fact13) (dec_false fact16) (dec_false fact20) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_true fact28) (dec_true fact29) (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact48) (dec_false fact49) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechUncountable.Space) ⊕ (Circle × Circle)), inferInstance, ⟨fact55, fact57⟩, realises17⟩
-- 0001000000000110000000000000: sum(stone-cech-remainder, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)))) := ⟨fact58, fact60, fact61, fact63, fact64, fact59, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)) = (fun i ↦ (24584 : Nat).testBit i.val) :=
  Core.mk_realises 24584 (dec_false fact58) (dec_false fact60) (dec_false fact61) (dec_true fact63) (dec_false fact64) (dec_false fact59) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (Circle × Circle)), inferInstance, ⟨fact87, fact88⟩, realises18⟩
-- 0000000000000110000010000000: sum(cantor-set, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact91, fact93, fact94, fact95, fact96, fact92, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact106, fact107, fact108, fact109, fact110, fact111, fact113, fact115, fact119, fact122, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  Core.mk_realises 1073152 (dec_false fact91) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact92) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact113) (dec_true fact115) (dec_false fact119) (dec_false fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073152 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact129, fact130⟩, realises48⟩
-- 0001000000000110000010000000: sum(cantor-set, stone-cech-remainder)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)))) := ⟨fact131, fact133, fact134, fact136, fact137, fact132, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)) = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  Core.mk_realises 1073160 (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_true fact136) (dec_false fact137) (dec_false fact132) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1073160 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.StoneCechRemainder)), inferInstance, ⟨fact160, fact161⟩, realises49⟩
-- 0000000000000010000010100000: sum(stone-cech-remainder, stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(Finite ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.FSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)))) := ⟨fact162, fact164, fact165, fact166, fact167, fact163, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow ((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  Core.mk_realises 5259264 (dec_false fact162) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact163) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5259264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.StoneCechRemainder) ⊕ (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact190, fact191⟩, realises75⟩
-- 0000000000000010000011100000: stone-cech-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness77 : (¬(Finite TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Countable TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space)) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space) ∧ (¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space) ∧ (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) ∧ (TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space) ∧ (¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.StoneCechUncountable.Space)) := ⟨fact1, fact192, fact5, Shared01.fact211, fact9, Shared01.fact207, Shared01.fact201, fact12, fact15, fact19, fact22, fact24, fact18, Shared01.fact206, fact21, fact30, fact33, fact32, fact36, fact38, Shared01.fact212, Shared01.fact202, Shared01.fact203, fact47, fact8, fact51, fact50, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises77 : Core.studyRow (TopologyByExample.StoneCechUncountable.Space) = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  Core.mk_realises 7356416 (dec_false fact1) (dec_false fact192) (dec_false fact5) (dec_false Shared01.fact211) (dec_false fact9) (dec_false Shared01.fact207) (dec_false Shared01.fact201) (dec_false fact12) (dec_false fact15) (dec_false fact19) (dec_false fact22) (dec_false fact24) (dec_false fact18) (dec_false Shared01.fact206) (dec_true fact21) (dec_false fact30) (dec_false fact33) (dec_false fact32) (dec_false fact36) (dec_false fact38) (dec_true Shared01.fact212) (dec_true Shared01.fact202) (dec_true Shared01.fact203) (dec_false fact47) (dec_false fact8) (dec_false fact51) (dec_false fact50) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow77 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7356416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.StoneCechUncountable.Space), inferInstance, ⟨Shared01.fact200, Shared01.fact204⟩, realises77⟩
-- 0000000011111100000010000010: product(fort-two-to-c, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact205, fact206, fact207, fact208, fact209, fact210, fact212, fact213, fact215, fact214, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact204, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  Core.mk_realises 68173568 (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209) (dec_true fact210) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact214) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact204) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173568 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact225, fact211⟩, realises103⟩
-- 0011000011111100000010000010: product(cantor-set, todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)))) := ⟨fact227, fact228, fact231, fact232, fact233, fact234, fact235, fact236, fact239, fact241, fact245, fact246, fact247, fact248, fact250, fact251, fact255, fact254, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact238, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  Core.mk_realises 68173580 (dec_false fact227) (dec_false fact228) (dec_true fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact239) (dec_true fact241) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_false fact250) (dec_false fact251) (dec_false fact255) (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact238) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68173580 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact266, fact249⟩, realises104⟩
-- 0011000011111100110010000010: todorcevic-corson-compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space)) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) ∧ (¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space)) := ⟨Shared00.fact207, Shared00.fact196, Shared00.fact182, Shared00.fact217, Shared00.fact212, Shared00.fact195, Shared00.fact194, Shared00.fact189, Shared00.fact197, Shared00.fact198, Shared00.fact199, Shared00.fact215, Shared00.fact216, Shared00.fact210, Shared00.fact193, Shared00.fact214, Shared00.fact185, Shared00.fact187, Shared00.fact211, Shared00.fact201, Shared00.fact188, Shared00.fact206, Shared00.fact208, Shared00.fact213, Shared00.fact203, Shared00.fact204, Shared00.fact183, Shared00.fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (TopologyByExample.TodorcevicCorsonCompact.Space) = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  Core.mk_realises 68370188 (dec_false Shared00.fact207) (dec_false Shared00.fact196) (dec_true Shared00.fact182) (dec_true Shared00.fact217) (dec_false Shared00.fact212) (dec_false Shared00.fact195) (dec_false Shared00.fact194) (dec_false Shared00.fact189) (dec_true Shared00.fact197) (dec_true Shared00.fact198) (dec_true Shared00.fact199) (dec_true Shared00.fact215) (dec_true Shared00.fact216) (dec_true Shared00.fact210) (dec_false Shared00.fact193) (dec_false Shared00.fact214) (dec_true Shared00.fact185) (dec_true Shared00.fact187) (dec_false Shared00.fact211) (dec_false Shared00.fact201) (dec_true Shared00.fact188) (dec_false Shared00.fact206) (dec_false Shared00.fact208) (dec_false Shared00.fact213) (dec_false Shared00.fact203) (dec_false Shared00.fact204) (dec_true Shared00.fact183) (dec_false Shared00.fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68370188 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TodorcevicCorsonCompact.Space), inferInstance, ⟨Shared00.fact184, Shared00.fact186⟩, realises107⟩
-- 0000000000000110000000000001: uniform-cone(stone-cech-uncountable)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space))) := ⟨fact268, fact270, fact271, fact272, fact273, fact269, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact286, fact285, fact287, fact288, fact289, fact291, fact290, fact292, fact293, fact294, fact295, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)) = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  Core.mk_realises 134242304 (dec_false fact268) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact269) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_false fact286) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact291) (dec_false fact290) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.StoneCechUncountable.Space)), inferInstance, ⟨fact298, fact284⟩, realises147⟩
-- 0011000011111100000000000011: uniform-cone(todorcevic-corson-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)))) ∧ (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space))) := ⟨fact300, fact302, fact303, fact304, fact305, fact301, fact306, fact307, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact319, fact318, fact320, fact321, fact322, fact324, fact323, fact325, fact326, fact327, fact308, fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)) = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  Core.mk_realises 201342732 (dec_false fact300) (dec_false fact302) (dec_true fact303) (dec_true fact304) (dec_false fact305) (dec_false fact301) (dec_false fact306) (dec_false fact307) (dec_true fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact319) (dec_false fact318) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact324) (dec_false fact323) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact308) (dec_true fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201342732 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.TodorcevicCorsonCompact.Space)), inferInstance, ⟨fact330, fact317⟩, realises168⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
