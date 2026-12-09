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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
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
import TopologyByExample.Theorems.CompactHausdorffExamples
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)
private noncomputable abbrev sp1 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev sp2 := (ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))
private noncomputable abbrev sp3 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp4 := (TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp6 := TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)
private noncomputable abbrev sp7 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp8 := (ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp10 := OnePoint TopologyByExample.OmegaOne
private theorem fact0 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact1 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact2 : ¬(Finite (sp8)) :=
  have _h4 : Nonempty (ℕ → Bool) := inferInstance
  have _h5 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ fact1 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact3 : ¬(Countable (sp8)) :=
  have _h8 : Nonempty (ℕ → Bool) := inferInstance
  have _h9 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ fact0 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact4 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact5 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp10) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact7 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ fact5 fact6 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)) (h1 := h1) (h2 := h2))
private theorem fact8 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact138 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact9 : CompactSpace (sp10) :=
  propLogic94 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact10 : T2Space (sp10) :=
  propLogic95 _ _ _ Shared01.fact192 Shared01.fact206 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact11 : TopologyByExample.WeightAtMostContinuum (sp10) :=
  propLogic10 _ _ _ _ fact9 fact10 fact6 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp10)) (h3 := h3))
private theorem fact12 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic144 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact13 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic71 _ _ Shared01.fact202 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact14 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp10)))
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h30 : Nonempty (ℕ → Bool) := inferInstance
  have _h31 : Nonempty (sp10) := inferInstance
  propLogic97 _ _ _ fact14 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact16 : ¬(TopologicalSpace.SeparableSpace (sp10)) :=
  propLogic143 _ _ Shared01.fact188 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact17 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h36 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact16 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact18 : ¬(∀ S : Set (Set (sp10)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic143 _ _ Shared01.fact187 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact19 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h41 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact18 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact20 : ¬(FirstCountableTopology (sp10)) :=
  propLogic96 _ _ _ Shared01.fact204 Shared01.fact200 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact21 : ¬(FirstCountableTopology (sp8)) :=
  have _h46 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact20 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact22 : T1Space (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact136 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact23 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := by
  have h53 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp10)) → (FirstCountableTopology (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp10))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp10))
  have h52 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := propLogic44 (TopologyByExample.CountablyTightSpace (sp10)) (FirstCountableTopology (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) fact23 fact20 h53
  exact h52
private theorem fact25 : SeqCompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact134 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact26 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic7 _ _ _ fact25 fact1 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact27 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic145 _ _ _ _ _ _ _ fact22 fact24 fact26 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact28 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact29 : ¬(SequentialSpace (sp10)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact30 : ¬(SequentialSpace (sp8)) :=
  have _h61 : Nonempty (ℕ → Bool) := inferInstance
  have _h62 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact29 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact31 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  have _h65 : Nonempty (ℕ → Bool) := inferInstance
  have _h66 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact24 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact32 : SeqCompactSpace (sp10) :=
  propLogic98 _ _ Shared01.fact197 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact33 : SeqCompactSpace (sp8) :=
  propLogic144 _ _ _ fact25 fact32 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact34 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h73 : Nonempty (ℕ → Bool) := inferInstance
  have _h74 : Nonempty (sp10) := inferInstance
  propLogic99 _ _ _ fact26 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact35 : T2Space (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact135 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact36 : T2Space (sp8) :=
  propLogic144 _ _ _ fact35 fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact37 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic2 _ _ _ fact36 fact33 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact38 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h83 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact13 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact39 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp10)) :=
  propLogic71 _ _ Shared01.fact201 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact40 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h88 : Nonempty (ℕ → Bool) := inferInstance
  have _h89 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact39 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact41 : FirstCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact131 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact42 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic85 _ _ Shared02.fact119 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact43 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic86 _ _ _ _ _ _ _ _ _ fact13 fact22 fact41 fact42 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact44 : ¬(TopologyByExample.HereditarilySeparableSpace (sp10)) :=
  propLogic143 _ _ Shared01.fact199 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact45 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h100 : Nonempty (ℕ → Bool) := inferInstance
  have _h101 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact44 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact46 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic85 _ _ Shared02.fact119 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact47 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h106 : Nonempty (ℕ → Bool) := inferInstance
  have _h107 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ fact46 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact48 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact117 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact49 : ZeroDimensionalSpace (sp10) :=
  propLogic102 _ _ _ Shared01.fact207 Shared01.fact206 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact50 : ZeroDimensionalSpace (sp8) :=
  propLogic144 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact51 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic23 _ _ _ fact25 fact1 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact52 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic19 _ _ _ fact35 fact51 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact53 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h120 : Nonempty (sp10) := inferInstance
  propLogic71 _ _ fact52 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact54 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact118 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact55 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic24 _ _ _ _ fact54 fact35 fact26 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact56 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h127 : Nonempty (ℕ → Bool) := inferInstance
  have _h128 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact55 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact57 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h131 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (CompletelyNormalSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp8))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp8))
  have h130 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) fact43 h131
  exact h130
private theorem fact58 : ¬(TopologyByExample.DyadicSpace (sp10)) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp10)))
private theorem fact59 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h135 : Nonempty (ℕ → Bool) := inferInstance
  have _h136 : Nonempty (sp10) := inferInstance
  propLogic97 _ _ _ fact58 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact60 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact61 : ¬(TopologyByExample.CorsonCompactSpace (sp10)) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp10)))
private theorem fact62 : ¬(TopologyByExample.EberleinCompactSpace (sp10)) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp10)))
private theorem fact63 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  have _h145 : Nonempty (ℕ → Bool) := inferInstance
  have _h146 : Nonempty (sp10) := inferInstance
  propLogic97 _ _ _ fact62 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact64 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  have _h149 : Nonempty (ℕ → Bool) := inferInstance
  have _h150 : Nonempty (sp10) := inferInstance
  propLogic97 _ _ _ fact61 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact65 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic91 _ _ Shared02.fact120 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact66 : ¬(PreconnectedSpace (sp8)) :=
  have _h155 : Nonempty (ℕ → Bool) := inferInstance
  have _h156 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ fact65 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact67 : CompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact115 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact68 : CompactSpace (sp8) :=
  propLogic144 _ _ _ fact67 fact9 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact69 : ¬(Finite (sp10)) :=
  propLogic143 _ _ Shared01.fact194 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact70 : ¬(Finite (sp1)) :=
  propLogic92 _ _ _ fact69 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact71 : ¬(Countable (sp10)) :=
  propLogic143 _ _ Shared01.fact189 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact72 : ¬(Countable (sp1)) :=
  propLogic92 _ _ _ fact71 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact73 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h172 : Nonempty (ℕ → Bool) := inferInstance
  have _h173 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic97 _ _ _ Shared00.fact68 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact74 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic97 _ _ _ fact73 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact75 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h178 : Nonempty (ℕ → Bool) := inferInstance
  have _h179 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic97 _ _ _ Shared00.fact67 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact76 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic97 _ _ _ fact75 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact77 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic92 _ _ _ fact14 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact78 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic92 _ _ _ fact16 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact79 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ fact18 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact80 : ¬(FirstCountableTopology (sp1)) :=
  propLogic92 _ _ _ fact20 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact81 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic92 _ _ _ fact60 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact82 : ¬(SequentialSpace (sp1)) :=
  propLogic92 _ _ _ fact29 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact83 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic92 _ _ _ fact24 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : TopologyByExample.RadialSpace (sp10) := by
  first
  | infer_instance
  |
    have h198 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp10)) := by
      clear * - 
      let X : Type _ := sp10
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp10))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp10))
    have h197 : TopologyByExample.RadialSpace (sp10) := propLogic1 (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (TopologyByExample.RadialSpace (sp10)) fact23 h198
    exact h197
private theorem fact85 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact123 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact86 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic144 _ _ _ fact85 Shared00.fact64 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact87 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact88 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact89 : TopologyByExample.RadialSpace (sp1) :=
  propLogic93 _ _ _ fact84 fact88 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact90 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic144 _ _ _ fact25 Shared00.fact83 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : SeqCompactSpace (sp1) :=
  propLogic93 _ _ _ fact32 fact90 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact92 : TopologyByExample.HasNontrivialConvergentSequence (sp10) :=
  propLogic0 _ _ Shared01.fact198 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic99 _ _ _ fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact94 : ¬(TopologyByExample.ContainsBetaNat (sp10)) :=
  propLogic14 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (sp10)))
private theorem fact95 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic144 _ _ _ fact35 Shared00.fact66 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact96 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic2 _ _ _ fact95 fact90 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact97 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic100 _ _ _ fact94 fact96 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact98 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic92 _ _ _ fact13 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact99 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic92 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact100 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic86 _ _ _ _ _ _ _ _ _ Shared00.fact98 fact22 fact41 fact42 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic97 _ _ _ fact100 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact102 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic92 _ _ _ fact44 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h236 : Nonempty (ℕ → Bool) := inferInstance
  have _h237 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic92 _ _ _ fact46 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic97 _ _ _ fact103 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact105 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic144 _ _ _ fact48 Shared00.fact73 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : ZeroDimensionalSpace (sp1) :=
  propLogic93 _ _ _ fact49 fact105 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact107 : ¬(ExtremallyDisconnected (sp10)) :=
  propLogic71 _ _ Shared01.fact196 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem fact108 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic92 _ _ _ fact107 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact109 : CompletelyRegularSpace (sp10) :=
  propLogic152 _ _ _ _ Shared01.fact192 Shared01.fact206 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact110 : ¬(TopologyByExample.FSpace (sp10)) :=
  propLogic24 _ _ _ _ fact109 fact10 fact92 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp10)))
private theorem fact111 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic92 _ _ _ fact110 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact112 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic144 _ _ _ fact67 Shared00.fact65 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h258 : Nonempty (ℕ → Bool) := inferInstance
  have _h259 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic153 _ _ _ _ _ Shared00.fact65 Shared00.fact96 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact114 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact9 fact112 fact113 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact115 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic92 _ _ _ fact58 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact116 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic92 _ _ _ fact62 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact117 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic92 _ _ _ fact61 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact118 : ¬(PreconnectedSpace (sp1)) :=
  have _h269 : Nonempty (sp10) := inferInstance
  have h271 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h271
  have h272 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h272
  have _h270 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact119 : CompactSpace (sp1) :=
  propLogic93 _ _ _ fact9 fact112 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact120 : T2Space (sp1) :=
  propLogic93 _ _ _ fact10 fact95 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact121 : ¬(Finite (sp3)) :=
  propLogic92 _ _ _ fact69 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact122 : ¬(Countable (sp3)) :=
  propLogic92 _ _ _ fact71 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact123 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ fact5 Shared03.fact114 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact124 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic93 _ _ _ fact6 fact123 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact125 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic144 _ _ _ fact8 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact126 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic93 _ _ _ fact11 fact125 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact127 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic92 _ _ _ fact14 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact128 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic92 _ _ _ fact16 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact129 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ fact18 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact130 : ¬(FirstCountableTopology (sp3)) :=
  propLogic92 _ _ _ fact20 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact131 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic92 _ _ _ fact60 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact132 : ¬(SequentialSpace (sp3)) :=
  propLogic92 _ _ _ fact29 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact133 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic92 _ _ _ fact24 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact134 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic144 _ _ _ fact85 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact135 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact136 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact137 : TopologyByExample.RadialSpace (sp3) :=
  propLogic93 _ _ _ fact84 fact136 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact138 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic144 _ _ _ fact25 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact139 : SeqCompactSpace (sp3) :=
  propLogic93 _ _ _ fact32 fact138 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact140 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic99 _ _ _ fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact141 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic144 _ _ _ fact35 Shared03.fact120 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact142 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic2 _ _ _ fact141 fact138 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact143 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic100 _ _ _ fact94 fact142 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact144 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic92 _ _ _ fact13 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact145 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic92 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact146 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic86 _ _ _ _ _ _ _ _ _ Shared03.fact144 fact22 fact41 fact42 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact147 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic97 _ _ _ fact146 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact148 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic92 _ _ _ fact44 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact149 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h336 : Nonempty (ℕ → Bool) := inferInstance
  have _h337 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic92 _ _ _ fact46 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact150 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic97 _ _ _ fact149 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact151 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic144 _ _ _ fact48 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact152 : ZeroDimensionalSpace (sp3) :=
  propLogic93 _ _ _ fact49 fact151 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact153 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic92 _ _ _ fact107 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact154 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic92 _ _ _ fact110 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact155 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic144 _ _ _ fact67 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact156 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h352 : Nonempty (ℕ → Bool) := inferInstance
  have _h353 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic153 _ _ _ _ _ Shared03.fact116 Shared03.fact143 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact157 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact9 fact155 fact156 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact158 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic92 _ _ _ fact58 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact159 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic92 _ _ _ fact62 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact160 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic92 _ _ _ fact61 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact161 : ¬(PreconnectedSpace (sp3)) :=
  have _h363 : Nonempty (sp10) := inferInstance
  have h365 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h365
  have h366 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h366
  have _h364 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact162 : CompactSpace (sp3) :=
  propLogic93 _ _ _ fact9 fact155 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact163 : T2Space (sp3) :=
  propLogic93 _ _ _ fact10 fact141 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact164 : ¬(Finite (sp0)) :=
  propLogic65 _ _ _ Shared02.fact57 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact165 : ¬(Countable (sp0)) :=
  propLogic65 _ _ _ Shared02.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact166 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic65 _ _ _ Shared02.fact43 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact167 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic63 _ _ _ Shared00.fact149 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact168 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact61 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact169 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic63 _ _ _ Shared00.fact167 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact170 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic67 _ _ _ Shared02.fact48 Shared00.fact151 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact171 : ¬(FirstCountableTopology (sp0)) :=
  propLogic65 _ _ _ Shared02.fact64 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact172 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact49 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact173 : ¬(SequentialSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact70 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact174 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact175 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact68 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact176 : ¬(SeqCompactSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact51 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact177 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic70 _ _ _ Shared02.fact58 Shared00.fact162 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact178 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic74 _ _ _ Shared02.fact42 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact179 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact60 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact180 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact65 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact181 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact45 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact182 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact66 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact183 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact69 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact184 : ZeroDimensionalSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact71 Shared00.fact175 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact185 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic65 _ _ _ Shared02.fact63 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact186 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact56 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact187 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ Shared02.fact44 Shared00.fact147 Shared02.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact188 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact59 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact189 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact62 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact190 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic65 _ _ _ Shared02.fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact191 : ¬(PreconnectedSpace (sp0)) :=
  have _h427 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h428 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact192 : CompactSpace (sp0) :=
  propLogic67 _ _ _ Shared02.fact44 Shared00.fact147 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact193 : T2Space (sp0) :=
  propLogic67 _ _ _ Shared02.fact46 Shared00.fact148 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact194 : ¬(Finite (sp2)) :=
  propLogic77 _ _ _ fact1 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact195 : ¬(Countable (sp2)) :=
  propLogic77 _ _ _ fact0 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact196 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared00.fact68 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact197 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic79 _ _ _ fact196 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact198 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic92 _ _ _ Shared00.fact67 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact199 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic79 _ _ _ fact198 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact200 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact201 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic79 _ _ _ fact200 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact202 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact81 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact203 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic79 _ _ _ fact202 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact204 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact205 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic79 _ _ _ fact204 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact206 : ¬(FirstCountableTopology (sp5)) :=
  propLogic92 _ _ _ Shared00.fact94 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact207 : ¬(FirstCountableTopology (sp2)) :=
  propLogic79 _ _ _ fact206 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact208 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic97 _ _ _ fact60 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact209 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic79 _ _ _ fact208 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact210 : ¬(SequentialSpace (sp5)) :=
  propLogic97 _ _ _ fact29 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact211 : ¬(SequentialSpace (sp2)) :=
  propLogic79 _ _ _ fact210 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact212 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic97 _ _ _ fact24 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact213 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic79 _ _ _ fact212 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact214 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h476 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h475 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic1 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact214 h476
    exact h475
private theorem fact216 : TopologyByExample.RadialSpace (sp5) :=
  propLogic93 _ _ _ Shared00.fact80 fact84 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact217 : TopologyByExample.RadialSpace (sp2) :=
  propLogic188 _ _ _ fact215 fact216 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact218 : SeqCompactSpace (sp5) :=
  propLogic93 _ _ _ Shared00.fact83 fact32 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact219 : SeqCompactSpace (sp2) :=
  propLogic188 _ _ _ fact25 fact218 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact220 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic84 _ _ _ fact26 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h489 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h488 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact214 h489
    exact h488
private theorem fact222 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 _ _ fact221 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact223 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic100 _ _ _ Shared00.fact78 fact94 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact224 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic189 _ _ _ fact222 fact223 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact225 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact98 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact226 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic79 _ _ _ fact225 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact227 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic97 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact228 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic79 _ _ _ fact227 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact229 : CompletelyNormalSpace (sp10) :=
  propLogic101 _ _ _ _ Shared01.fact186 Shared01.fact192 Shared01.fact206 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact230 : CompletelyNormalSpace (sp5) :=
  propLogic93 _ _ _ Shared00.fact70 fact229 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact231 : CompletelyNormalSpace (sp2) :=
  propLogic188 _ _ _ fact221 fact230 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact232 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact95 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact233 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic79 _ _ _ fact232 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact234 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic77 _ _ _ fact46 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact235 : ZeroDimensionalSpace (sp5) :=
  propLogic93 _ _ _ Shared00.fact73 fact49 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact236 : ZeroDimensionalSpace (sp2) :=
  propLogic188 _ _ _ fact48 fact235 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact237 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic77 _ _ _ fact52 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact238 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic77 _ _ _ fact55 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact239 : CompactSpace (sp5) :=
  propLogic93 _ _ _ Shared00.fact65 fact9 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact240 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic103 _ _ _ _ _ Shared00.fact65 fact9 Shared00.fact96 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact241 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic106 _ _ _ _ _ fact67 fact239 fact240 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact242 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact88 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact243 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic79 _ _ _ fact242 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact244 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact62 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact245 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic79 _ _ _ fact244 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact246 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic97 _ _ _ fact61 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact247 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic79 _ _ _ fact246 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact248 : ¬(PreconnectedSpace (sp2)) :=
  have _h541 : Nonempty (ℕ → Bool) := inferInstance
  have h543 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h543
  have _h542 : Nonempty (sp5) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact249 : CompactSpace (sp2) :=
  propLogic188 _ _ _ fact67 fact239 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact250 : T2Space (sp5) :=
  propLogic93 _ _ _ Shared00.fact66 fact10 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact251 : T2Space (sp2) :=
  propLogic188 _ _ _ fact35 fact250 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact252 : ¬(Finite (sp4)) :=
  have _h552 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h553 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact89 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact253 : ¬(Countable (sp4)) :=
  have _h556 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h557 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact254 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h560 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h561 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact68 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact255 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h564 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h565 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact67 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact256 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h568 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h569 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact97 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact257 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h572 : Nonempty (sp10) := inferInstance
  propLogic71 _ _ Shared00.fact81 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact258 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h575 : Nonempty (sp10) := inferInstance
  propLogic71 _ _ Shared00.fact84 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact259 : ¬(FirstCountableTopology (sp4)) :=
  have _h578 : Nonempty (sp10) := inferInstance
  propLogic71 _ _ Shared00.fact94 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact260 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic145 _ _ _ _ _ _ _ Shared00.fact99 fact24 Shared00.fact92 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact261 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact262 : ¬(SequentialSpace (sp4)) :=
  have _h585 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h586 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact29 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact263 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h589 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h590 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact24 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact264 : SeqCompactSpace (sp4) :=
  propLogic144 _ _ _ Shared00.fact83 fact32 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact265 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h595 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h596 : Nonempty (sp10) := inferInstance
  propLogic99 _ _ _ Shared00.fact92 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact266 : T2Space (sp4) :=
  propLogic144 _ _ _ Shared00.fact66 fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact267 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic2 _ _ _ fact266 fact264 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact268 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h603 : Nonempty (sp10) := inferInstance
  propLogic71 _ _ Shared00.fact98 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact269 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h606 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h607 : Nonempty (sp10) := inferInstance
  propLogic146 _ _ _ fact39 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact270 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic184 _ _ _ _ _ _ _ _ _ Shared00.fact65 Shared00.fact99 Shared00.fact89 fact13 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact271 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h612 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h613 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ Shared00.fact95 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact272 : TopologyByExample.ScatteredSpace (sp10) :=
  propLogic140 _ _ Shared01.fact203 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact273 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic144 _ _ _ Shared00.fact72 fact272 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact274 : ZeroDimensionalSpace (sp4) :=
  propLogic144 _ _ _ Shared00.fact73 fact49 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact275 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h622 : Nonempty (sp10) := inferInstance
  propLogic71 _ _ Shared00.fact91 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact276 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h625 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h626 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ Shared00.fact93 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact277 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h629 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h630 : Nonempty (sp10) := inferInstance
  propLogic161 _ _ _ _ _ Shared00.fact65 Shared00.fact96 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact278 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h633 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h634 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact88 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact279 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h637 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h638 : Nonempty (sp10) := inferInstance
  propLogic97 _ _ _ fact62 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact280 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h641 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h642 : Nonempty (sp10) := inferInstance
  propLogic97 _ _ _ fact61 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact281 : ¬(PreconnectedSpace (sp4)) :=
  have _h645 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h646 : Nonempty (sp10) := inferInstance
  propLogic92 _ _ _ Shared00.fact77 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact282 : CompactSpace (sp4) :=
  propLogic144 _ _ _ Shared00.fact65 fact9 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact283 : ¬(Finite (sp5)) :=
  propLogic92 _ _ _ Shared00.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact284 : ¬(Countable (sp5)) :=
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact285 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic99 _ _ _ Shared00.fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact286 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic93 _ _ _ Shared00.fact72 fact272 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact287 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic92 _ _ _ Shared00.fact91 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact288 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic92 _ _ _ Shared00.fact93 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact289 : ¬(PreconnectedSpace (sp5)) :=
  have _h663 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h664 : Nonempty (sp10) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact290 : ¬(Finite (sp7)) :=
  propLogic65 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact291 : ¬(Countable (sp7)) :=
  propLogic65 _ _ _ Shared03.fact125 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact292 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic67 _ _ _ Shared03.fact114 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact293 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic67 _ _ _ Shared03.fact149 fact11 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact294 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact127 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact295 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact141 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact296 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ Shared03.fact128 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact297 : ¬(FirstCountableTopology (sp7)) :=
  propLogic65 _ _ _ Shared03.fact126 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact298 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic63 _ _ _ fact60 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact299 : ¬(SequentialSpace (sp7)) :=
  propLogic63 _ _ _ fact29 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact300 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic63 _ _ _ fact24 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact301 : TopologyByExample.RadialSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact145 fact84 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact302 : SeqCompactSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact121 fact32 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact303 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic74 _ _ _ Shared03.fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact304 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic70 _ _ _ Shared03.fact122 fact94 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact305 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact144 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact306 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic63 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact307 : CompletelyNormalSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact117 fact229 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact308 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact142 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact309 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact146 fact272 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact310 : ZeroDimensionalSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact118 fact49 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact311 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic65 _ _ _ Shared03.fact138 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact312 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact140 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact313 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ Shared03.fact116 fact9 Shared03.fact143 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact314 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic65 _ _ _ Shared03.fact135 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact315 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic63 _ _ _ fact62 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact316 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic63 _ _ _ fact61 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact317 : ¬(PreconnectedSpace (sp7)) :=
  have _h721 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h722 : Nonempty (sp10) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact318 : CompactSpace (sp7) :=
  propLogic67 _ _ _ Shared03.fact116 fact9 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact319 : T2Space (sp7) :=
  propLogic67 _ _ _ Shared03.fact120 fact10 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact320 : ¬(Finite (sp9)) :=
  propLogic92 _ _ _ fact1 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact321 : ¬(Countable (sp9)) :=
  propLogic92 _ _ _ fact0 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact322 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic93 _ _ _ fact5 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact323 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic93 _ _ _ fact8 fact11 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact324 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic97 _ _ _ fact14 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact325 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic97 _ _ _ fact16 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact326 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ fact18 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact327 : ¬(FirstCountableTopology (sp9)) :=
  propLogic97 _ _ _ fact20 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact328 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic97 _ _ _ fact60 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact329 : ¬(SequentialSpace (sp9)) :=
  propLogic97 _ _ _ fact29 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact330 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic97 _ _ _ fact24 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact331 : TopologyByExample.RadialSpace (sp9) :=
  propLogic93 _ _ _ fact215 fact84 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact332 : SeqCompactSpace (sp9) :=
  propLogic93 _ _ _ fact25 fact32 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact333 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic99 _ _ _ fact26 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact334 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic100 _ _ _ fact222 fact94 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact335 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic97 _ _ _ fact13 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact336 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic97 _ _ _ fact39 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact337 : CompletelyNormalSpace (sp9) :=
  propLogic93 _ _ _ fact221 fact229 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact338 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic97 _ _ _ fact44 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact339 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic92 _ _ _ fact46 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact340 : ZeroDimensionalSpace (sp9) :=
  propLogic93 _ _ _ fact48 fact49 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact341 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic92 _ _ _ fact52 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact342 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic92 _ _ _ fact55 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h775 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp10
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h774 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic135 (CompactSpace (sp10)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact67 fact9 fact214 fact23 h775
    exact h774
private theorem fact344 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic97 _ _ _ fact58 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact345 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic97 _ _ _ fact62 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact346 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic97 _ _ _ fact61 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact347 : ¬(PreconnectedSpace (sp9)) :=
  have _h783 : Nonempty (ℕ → Bool) := inferInstance
  have _h784 : Nonempty (sp10) := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact348 : CompactSpace (sp9) :=
  propLogic93 _ _ _ fact67 fact9 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact349 : T2Space (sp9) :=
  propLogic93 _ _ _ fact35 fact10 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact350 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ Shared01.fact202 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact351 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact350 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
private theorem fact352 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ Shared01.fact205 fact351 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact353 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic71 _ _ fact352 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(PreconnectedSpace (sp10)) := by
  have h799 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (PreconnectedSpace (sp10)) → (LocallyConnectedSpace (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : PreconnectedSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp10))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp10))
  have h790 : ¬(PreconnectedSpace (sp10)) := propLogic55 (PreconnectedSpace (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (LocallyConnectedSpace (sp10)) fact23 fact353 h799
  exact h790
private theorem fact355 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic4 _ _ Shared00.fact167 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact356 : ¬(SecondCountableTopology (sp6)) :=
  propLogic80 _ _ fact355 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact357 : ¬(Finite (sp6)) :=
  propLogic4 _ _ fact356 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact358 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact167 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact359 : ¬(Countable (sp6)) :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact360 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic91 _ _ Shared00.fact150 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact361 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic91 _ _ Shared00.fact149 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact362 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic80 _ _ Shared00.fact165 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact363 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic81 _ _ Shared00.fact151 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact364 : ¬(FirstCountableTopology (sp6)) :=
  propLogic91 _ _ Shared00.fact164 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact365 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic80 _ _ Shared00.fact158 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact366 : ¬(SequentialSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact171 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact367 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic154 _ _ _ _ Shared00.fact147 Shared00.fact148 Shared00.fact160 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact368 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic80 _ _ Shared00.fact160 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact369 : ¬(SeqCompactSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact170 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact370 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h831 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic94 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact371 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic81 _ _ Shared00.fact152 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact372 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact169 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact373 : T2Space (sp6) :=
  propLogic1 _ _ Shared00.fact148 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact374 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic80 _ _ Shared00.fact153 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact375 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic8 _ _ _ fact373 fact374 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp6)))
private theorem fact376 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact168 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact377 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h846 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic73 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h849 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic73 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact379 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h853 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic73 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact380 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic4 _ _ fact379 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp6)))
private theorem fact381 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic80 _ _ Shared00.fact156 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact382 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic80 _ _ Shared00.fact163 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact383 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact166 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact384 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic91 _ _ Shared00.fact159 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact385 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic94 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact386 : PreconnectedSpace (sp6) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact387 : CompactSpace (sp6) :=
  have _h869 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic1 _ _ Shared00.fact147 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact2, fact3, fact7, fact12, fact15, fact17, fact19, fact21, fact28, fact30, fact31, fact27, fact33, fact34, fact37, fact38, fact40, fact43, fact45, fact47, fact50, fact53, fact56, fact57, fact59, fact63, fact64, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact2) (dec_false fact3) (dec_true fact7) (dec_true fact12) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact28) (dec_false fact30) (dec_false fact31) (dec_false fact27) (dec_true fact33) (dec_true fact34) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_true fact50) (dec_false fact53) (dec_false fact56) (dec_false fact57) (dec_false fact59) (dec_false fact63) (dec_false fact64) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact68, fact36⟩, realises31⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact70, fact72, fact74, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact89, fact91, fact93, fact97, fact98, fact99, fact101, fact102, fact104, fact106, fact108, fact111, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact89) (dec_true fact91) (dec_true fact93) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact104) (dec_true fact106) (dec_false fact108) (dec_false fact111) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact119, fact120⟩, realises36⟩
-- 0011000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact121, fact122, fact124, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact137, fact139, fact140, fact143, fact144, fact145, fact147, fact148, fact150, fact152, fact153, fact154, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  Core.mk_realises 1062924 (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact137) (dec_true fact139) (dec_true fact140) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact147) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact162, fact163⟩, realises38⟩
-- 0000001000000010000010000000: sum(beta-nat-identified-pair, measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) := ⟨fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  Core.mk_realises 1065024 (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact192, fact193⟩, realises45⟩
-- 0000000000011100010010000000: sum(cantor-set, sum(fort-two-to-c, omega-one-plus-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) := ⟨fact194, fact195, fact197, fact199, fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact217, fact219, fact220, fact224, fact226, fact228, fact231, fact233, fact234, fact236, fact237, fact238, fact241, fact243, fact245, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  Core.mk_realises 1193984 (dec_false fact194) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_true fact217) (dec_true fact219) (dec_true fact220) (dec_false fact224) (dec_false fact226) (dec_false fact228) (dec_true fact231) (dec_false fact233) (dec_false fact234) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_false fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), inferInstance, ⟨fact249, fact251⟩, realises53⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact261, fact262, fact263, fact260, fact264, fact265, fact267, fact268, fact269, fact270, fact271, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact260) (dec_true fact264) (dec_true fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact282, fact266⟩, realises60⟩
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact283, fact284, fact196, fact198, fact200, fact202, fact204, fact206, fact208, fact210, fact212, fact216, fact218, fact285, fact223, fact225, fact227, fact230, fact232, fact286, fact235, fact287, fact288, fact240, fact242, fact244, fact246, fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact283) (dec_false fact284) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_true fact216) (dec_true fact218) (dec_true fact285) (dec_false fact223) (dec_false fact225) (dec_false fact227) (dec_true fact230) (dec_false fact232) (dec_true fact286) (dec_true fact235) (dec_false fact287) (dec_false fact288) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_false fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact239, fact250⟩, realises71⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_true fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact318, fact319⟩, realises72⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact348, fact349⟩, realises88⟩
-- 0011000000011100010110010000: omega-one-plus-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(Finite (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Countable (OnePoint TopologyByExample.OmegaOne))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.OmegaOne))) := ⟨fact69, fact71, fact6, fact11, fact14, fact16, fact18, fact20, fact60, fact29, fact24, fact84, fact32, fact92, fact94, fact13, fact39, fact229, fact44, fact272, fact49, fact107, fact110, fact23, fact58, fact62, fact61, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  Core.mk_realises 10106892 (dec_false fact69) (dec_false fact71) (dec_true fact6) (dec_true fact11) (dec_false fact14) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact60) (dec_false fact29) (dec_false fact24) (dec_true fact84) (dec_true fact32) (dec_true fact92) (dec_false fact94) (dec_false fact13) (dec_false fact39) (dec_true fact229) (dec_false fact44) (dec_true fact272) (dec_true fact49) (dec_false fact107) (dec_false fact110) (dec_true fact23) (dec_false fact58) (dec_false fact62) (dec_false fact61) (dec_false fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, ⟨fact9, fact10⟩, realises92⟩
-- 0000001000000110000000000001: uniform-cone(measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) := ⟨fact357, fact359, fact360, fact361, fact362, fact358, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact375, fact374, fact376, fact377, fact378, fact380, fact379, fact381, fact382, fact383, fact384, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  Core.mk_realises 134242368 (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact358) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372) (dec_false fact375) (dec_false fact374) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact380) (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact387, fact373⟩, realises149⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
