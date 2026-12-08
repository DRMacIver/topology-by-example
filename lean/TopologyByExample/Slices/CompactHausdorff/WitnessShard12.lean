/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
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
import TopologyByExample.Theorems.UniformCone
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
private noncomputable abbrev sp0 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp1 := (TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)
private noncomputable abbrev sp2 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))
private noncomputable abbrev sp3 := (ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))
private noncomputable abbrev sp4 := (OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp5 := (TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp6 := (TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp7 := (OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp8 := (ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp10 := OnePoint TopologyByExample.OmegaOne
private theorem fact0 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact1 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact2 : ¬(Finite (sp8)) :=
  have _h4 : Nonempty (ℕ → Bool) := inferInstance
  have _h5 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ fact1 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact3 : ¬(Countable (sp8)) :=
  have _h8 : Nonempty (ℕ → Bool) := inferInstance
  have _h9 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ fact0 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact4 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact5 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp10) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact7 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic140 _ _ _ fact5 fact6 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)) (h1 := h1) (h2 := h2))
private theorem fact8 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared02.fact136 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact9 : CompactSpace (sp10) :=
  propLogic91 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact10 : T2Space (sp10) :=
  propLogic92 _ _ _ Shared01.fact177 Shared01.fact180 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact11 : TopologyByExample.WeightAtMostContinuum (sp10) :=
  propLogic20 _ _ _ _ fact9 fact10 fact6 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp10)) (h3 := h3))
private theorem fact12 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic140 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact13 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
private theorem fact14 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic69 _ _ fact13 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact15 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic12 _ _ fact14 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp10)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h30 : Nonempty (ℕ → Bool) := inferInstance
  have _h31 : Nonempty (sp10) := inferInstance
  propLogic94 _ _ _ fact15 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact17 : ¬(TopologicalSpace.SeparableSpace (sp10)) :=
  propLogic139 _ _ Shared01.fact176 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact18 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h36 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact17 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact19 : ¬(∀ S : Set (Set (sp10)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic139 _ _ Shared01.fact169 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact20 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h41 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact19 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact21 : ¬(FirstCountableTopology (sp10)) :=
  propLogic93 _ _ _ Shared01.fact178 Shared01.fact173 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact22 : ¬(FirstCountableTopology (sp8)) :=
  have _h46 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact21 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact23 : T1Space (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact133 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact24 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := by
  have h53 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp10)) → (FirstCountableTopology (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp10))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp10))
  have h52 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := propLogic6 (TopologyByExample.CountablyTightSpace (sp10)) (FirstCountableTopology (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) fact24 fact21 h53
  exact h52
private theorem fact26 : SeqCompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact130 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact27 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic45 _ _ _ fact26 fact1 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact28 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic141 _ _ _ _ _ _ _ fact23 fact25 fact27 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact29 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic12 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact30 : ¬(SequentialSpace (sp10)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact31 : ¬(SequentialSpace (sp8)) :=
  have _h61 : Nonempty (ℕ → Bool) := inferInstance
  have _h62 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact30 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact32 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  have _h65 : Nonempty (ℕ → Bool) := inferInstance
  have _h66 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact25 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact33 : SeqCompactSpace (sp10) :=
  propLogic95 _ _ Shared01.fact172 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact34 : SeqCompactSpace (sp8) :=
  propLogic140 _ _ _ fact26 fact33 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact35 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h73 : Nonempty (ℕ → Bool) := inferInstance
  have _h74 : Nonempty (sp10) := inferInstance
  propLogic96 _ _ _ fact27 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact36 : T2Space (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact132 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact37 : T2Space (sp8) :=
  propLogic140 _ _ _ fact36 fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact38 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic41 _ _ _ fact37 fact34 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact39 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h83 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact14 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact40 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp10)) :=
  propLogic69 _ _ Shared01.fact174 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact41 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h88 : Nonempty (ℕ → Bool) := inferInstance
  have _h89 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact40 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact42 : FirstCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact126 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact43 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic82 _ _ Shared02.fact116 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact44 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic83 _ _ _ _ _ _ _ _ _ fact14 fact23 fact42 fact43 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact45 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ Shared01.fact176 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact46 : ¬(TopologyByExample.HereditarilySeparableSpace (sp10)) :=
  propLogic139 _ _ fact45 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact47 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h102 : Nonempty (ℕ → Bool) := inferInstance
  have _h103 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact46 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact48 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic82 _ _ Shared02.fact116 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h108 : Nonempty (ℕ → Bool) := inferInstance
  have _h109 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ fact48 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact50 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact114 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact51 : ZeroDimensionalSpace (sp10) :=
  propLogic99 _ _ _ Shared01.fact181 Shared01.fact180 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact52 : ZeroDimensionalSpace (sp8) :=
  propLogic140 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact53 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic44 _ _ _ fact26 fact1 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact54 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact36 fact53 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact55 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h122 : Nonempty (sp10) := inferInstance
  propLogic69 _ _ fact54 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact56 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact115 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact57 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact56 fact36 fact27 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact58 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h129 : Nonempty (ℕ → Bool) := inferInstance
  have _h130 : Nonempty (sp10) := inferInstance
  propLogic143 _ _ _ fact57 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h133 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (CompletelyNormalSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp8))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp8))
  have h132 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) fact44 h133
  exact h132
private theorem fact60 : ¬(TopologyByExample.DyadicSpace (sp10)) :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp10)))
private theorem fact61 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h137 : Nonempty (ℕ → Bool) := inferInstance
  have _h138 : Nonempty (sp10) := inferInstance
  propLogic94 _ _ _ fact60 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact62 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic12 _ _ fact30 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact63 : ¬(TopologyByExample.CorsonCompactSpace (sp10)) :=
  propLogic12 _ _ fact62 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp10)))
private theorem fact64 : ¬(TopologyByExample.EberleinCompactSpace (sp10)) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp10)))
private theorem fact65 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  have _h147 : Nonempty (ℕ → Bool) := inferInstance
  have _h148 : Nonempty (sp10) := inferInstance
  propLogic94 _ _ _ fact64 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact66 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  have _h151 : Nonempty (ℕ → Bool) := inferInstance
  have _h152 : Nonempty (sp10) := inferInstance
  propLogic94 _ _ _ fact63 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact67 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic88 _ _ Shared02.fact117 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact68 : ¬(PreconnectedSpace (sp8)) :=
  have _h157 : Nonempty (ℕ → Bool) := inferInstance
  have _h158 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ fact67 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact69 : CompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact112 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact70 : CompactSpace (sp8) :=
  propLogic140 _ _ _ fact69 fact9 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact71 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic0 _ _ Shared01.fact166 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact72 : ¬(Finite (sp10)) :=
  propLogic139 _ _ fact71 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact73 : ¬(Finite (sp2)) :=
  propLogic89 _ _ _ fact72 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact74 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic12 _ _ Shared01.fact176 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact75 : ¬(Countable (sp10)) :=
  propLogic139 _ _ fact74 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact76 : ¬(Countable (sp2)) :=
  propLogic89 _ _ _ fact75 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact77 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h178 : Nonempty (ℕ → Bool) := inferInstance
  have _h179 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic94 _ _ _ Shared02.fact142 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact78 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic94 _ _ _ fact77 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact79 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h184 : Nonempty (ℕ → Bool) := inferInstance
  have _h185 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic94 _ _ _ Shared02.fact141 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact80 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic94 _ _ _ fact79 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact81 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic89 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact82 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic89 _ _ _ fact17 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact83 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ fact19 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact84 : ¬(FirstCountableTopology (sp2)) :=
  propLogic89 _ _ _ fact21 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact85 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic89 _ _ _ fact62 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact86 : ¬(SequentialSpace (sp2)) :=
  propLogic89 _ _ _ fact30 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact87 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic89 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.RadialSpace (sp10) := by
  first
  | infer_instance
  |
    have h204 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp10)) := by
      clear * - 
      let X : Type _ := sp10
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp10))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp10))
    have h203 : TopologyByExample.RadialSpace (sp10) := propLogic7 (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (TopologyByExample.RadialSpace (sp10)) fact24 h204
    exact h203
private theorem fact89 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic7 _ _ Shared02.fact120 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact90 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic140 _ _ _ fact89 Shared02.fact138 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact92 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact93 : TopologyByExample.RadialSpace (sp2) :=
  propLogic90 _ _ _ fact88 fact92 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact94 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic140 _ _ _ fact26 Shared02.fact157 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : SeqCompactSpace (sp2) :=
  propLogic90 _ _ _ fact33 fact94 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h222 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h221 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic15 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) Shared01.fact167 Shared01.fact171 h222
    exact h221
private theorem fact97 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic45 _ _ _ fact96 fact71 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
private theorem fact98 : TopologyByExample.HasNontrivialConvergentSequence (sp10) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact99 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic96 _ _ _ fact98 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact100 : ¬(TopologyByExample.ContainsBetaNat (sp10)) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (sp10)))
private theorem fact101 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic140 _ _ _ fact36 Shared02.fact140 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic41 _ _ _ fact101 fact94 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact103 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic97 _ _ _ fact100 fact102 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact104 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic89 _ _ _ fact14 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact105 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic89 _ _ _ fact40 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact106 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic83 _ _ _ _ _ _ _ _ _ Shared02.fact172 fact23 fact42 fact43 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact107 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic94 _ _ _ fact106 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact108 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic89 _ _ _ fact46 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h246 : Nonempty (ℕ → Bool) := inferInstance
  have _h247 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic89 _ _ _ fact48 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic94 _ _ _ fact109 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact111 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic140 _ _ _ fact50 Shared02.fact147 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : ZeroDimensionalSpace (sp2) :=
  propLogic90 _ _ _ fact51 fact111 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact113 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic44 _ _ _ fact96 fact71 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact114 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ Shared01.fact177 fact113 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact115 : ¬(ExtremallyDisconnected (sp10)) :=
  propLogic69 _ _ fact114 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem fact116 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic89 _ _ _ fact115 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact117 : CompletelyRegularSpace (sp10) :=
  propLogic148 _ _ _ _ Shared01.fact177 Shared01.fact180 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact118 : ¬(TopologyByExample.FSpace (sp10)) :=
  propLogic9 _ _ _ _ fact117 fact10 fact98 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp10)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic89 _ _ _ fact118 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact120 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic140 _ _ _ fact69 Shared02.fact139 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact121 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h272 : Nonempty (ℕ → Bool) := inferInstance
  have _h273 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic149 _ _ _ _ _ Shared02.fact139 Shared02.fact170 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact122 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact9 fact120 fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact123 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic89 _ _ _ fact60 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact124 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic89 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact125 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic89 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact126 : ¬(PreconnectedSpace (sp2)) :=
  have _h283 : Nonempty (sp10) := inferInstance
  have h285 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h285
  have h286 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h286
  have _h284 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact127 : CompactSpace (sp2) :=
  propLogic90 _ _ _ fact9 fact120 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact128 : T2Space (sp2) :=
  propLogic90 _ _ _ fact10 fact101 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact129 : ¬(Finite (sp4)) :=
  propLogic89 _ _ _ fact72 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact130 : ¬(Countable (sp4)) :=
  propLogic89 _ _ _ fact75 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact131 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic140 _ _ _ fact5 Shared01.fact84 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact132 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ fact6 fact131 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact133 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic140 _ _ _ fact8 Shared01.fact119 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact134 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic90 _ _ _ fact11 fact133 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact135 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic89 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact136 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic89 _ _ _ fact17 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact137 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ fact19 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact138 : ¬(FirstCountableTopology (sp4)) :=
  propLogic89 _ _ _ fact21 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact139 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic89 _ _ _ fact62 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact140 : ¬(SequentialSpace (sp4)) :=
  propLogic89 _ _ _ fact30 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact141 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic89 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact142 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic140 _ _ _ fact89 Shared01.fact94 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact143 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact144 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact145 : TopologyByExample.RadialSpace (sp4) :=
  propLogic90 _ _ _ fact88 fact144 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact146 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic140 _ _ _ fact26 Shared01.fact91 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact147 : SeqCompactSpace (sp4) :=
  propLogic90 _ _ _ fact33 fact146 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact148 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic96 _ _ _ fact98 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact149 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic140 _ _ _ fact36 Shared01.fact90 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact150 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic41 _ _ _ fact149 fact146 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact151 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic97 _ _ _ fact100 fact150 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact152 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic89 _ _ _ fact14 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact153 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic89 _ _ _ fact40 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact154 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic83 _ _ _ _ _ _ _ _ _ Shared01.fact114 fact23 fact42 fact43 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact155 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic94 _ _ _ fact154 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact156 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic89 _ _ _ fact46 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact157 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h350 : Nonempty (ℕ → Bool) := inferInstance
  have _h351 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic89 _ _ _ fact48 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic94 _ _ _ fact157 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact159 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic140 _ _ _ fact50 Shared01.fact88 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact160 : ZeroDimensionalSpace (sp4) :=
  propLogic90 _ _ _ fact51 fact159 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact161 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic89 _ _ _ fact115 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact162 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic89 _ _ _ fact118 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact163 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic140 _ _ _ fact69 Shared01.fact86 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact164 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h366 : Nonempty (ℕ → Bool) := inferInstance
  have _h367 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic149 _ _ _ _ _ Shared01.fact86 Shared01.fact113 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact165 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic121 _ _ _ _ _ fact9 fact163 fact164 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact166 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic89 _ _ _ fact60 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact167 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic89 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact168 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic89 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact169 : ¬(PreconnectedSpace (sp4)) :=
  have _h377 : Nonempty (sp10) := inferInstance
  have h379 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h379
  have h380 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h380
  have _h378 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact170 : CompactSpace (sp4) :=
  propLogic90 _ _ _ fact9 fact163 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact171 : T2Space (sp4) :=
  propLogic90 _ _ _ fact10 fact149 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact172 : ¬(Finite (sp1)) :=
  propLogic63 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact173 : ¬(Countable (sp1)) :=
  propLogic63 _ _ _ Shared02.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact174 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared02.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact175 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic61 _ _ _ Shared01.fact164 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact176 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact177 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic61 _ _ _ Shared01.fact160 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact178 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ Shared02.fact44 Shared01.fact155 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact179 : ¬(FirstCountableTopology (sp1)) :=
  propLogic63 _ _ _ Shared02.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact180 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact181 : ¬(SequentialSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact182 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact183 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact184 : ¬(SeqCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact185 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  propLogic68 _ _ _ Shared02.fact54 Shared01.fact159 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact186 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic72 _ _ _ Shared02.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact187 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact188 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact189 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact190 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact191 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact192 : ZeroDimensionalSpace (sp1) :=
  propLogic65 _ _ _ Shared02.fact67 Shared01.fact165 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact193 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic63 _ _ _ Shared02.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact194 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact195 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared02.fact40 Shared01.fact154 Shared02.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact196 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact197 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact198 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic63 _ _ _ Shared02.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact199 : ¬(PreconnectedSpace (sp1)) :=
  have _h441 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h442 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact200 : CompactSpace (sp1) :=
  propLogic65 _ _ _ Shared02.fact40 Shared01.fact154 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact201 : T2Space (sp1) :=
  propLogic65 _ _ _ Shared02.fact42 Shared01.fact157 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact202 : ¬(Finite (sp3)) :=
  propLogic75 _ _ _ fact1 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact203 : ¬(Countable (sp3)) :=
  propLogic75 _ _ _ fact0 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact204 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared02.fact142 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact205 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic76 _ _ _ fact204 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact206 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact207 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic76 _ _ _ fact206 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact208 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic89 _ _ _ Shared02.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact209 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic76 _ _ _ fact208 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact210 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic89 _ _ _ Shared02.fact155 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact211 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic76 _ _ _ fact210 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact212 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared02.fact158 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact213 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ fact212 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact214 : ¬(FirstCountableTopology (sp6)) :=
  propLogic89 _ _ _ Shared02.fact168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact215 : ¬(FirstCountableTopology (sp3)) :=
  propLogic76 _ _ _ fact214 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact216 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic94 _ _ _ fact62 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact217 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic76 _ _ _ fact216 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact218 : ¬(SequentialSpace (sp6)) :=
  propLogic94 _ _ _ fact30 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact219 : ¬(SequentialSpace (sp3)) :=
  propLogic76 _ _ _ fact218 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact220 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic94 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact221 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic76 _ _ _ fact220 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact222 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h490 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h489 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic7 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact222 h490
    exact h489
private theorem fact224 : TopologyByExample.RadialSpace (sp6) :=
  propLogic90 _ _ _ Shared02.fact154 fact88 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact225 : TopologyByExample.RadialSpace (sp3) :=
  propLogic179 _ _ _ fact223 fact224 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact226 : SeqCompactSpace (sp6) :=
  propLogic90 _ _ _ Shared02.fact157 fact33 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact227 : SeqCompactSpace (sp3) :=
  propLogic179 _ _ _ fact26 fact226 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic81 _ _ _ fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h503 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h502 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact222 h503
    exact h502
private theorem fact230 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact231 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic97 _ _ _ Shared02.fact152 fact100 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact232 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic180 _ _ _ fact230 fact231 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact233 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic89 _ _ _ Shared02.fact172 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact234 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic76 _ _ _ fact233 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact235 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic94 _ _ _ fact40 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact236 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic76 _ _ _ fact235 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact237 : CompletelyNormalSpace (sp10) :=
  propLogic98 _ _ _ _ Shared01.fact168 Shared01.fact177 Shared01.fact180 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact238 : CompletelyNormalSpace (sp6) :=
  propLogic90 _ _ _ Shared02.fact144 fact237 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact239 : CompletelyNormalSpace (sp3) :=
  propLogic179 _ _ _ fact229 fact238 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact240 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic89 _ _ _ Shared02.fact169 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact241 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic76 _ _ _ fact240 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact242 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic75 _ _ _ fact48 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact243 : ZeroDimensionalSpace (sp6) :=
  propLogic90 _ _ _ Shared02.fact147 fact51 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact244 : ZeroDimensionalSpace (sp3) :=
  propLogic179 _ _ _ fact50 fact243 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact245 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic75 _ _ _ fact54 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact246 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic75 _ _ _ fact57 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact247 : CompactSpace (sp6) :=
  propLogic90 _ _ _ Shared02.fact139 fact9 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact248 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic100 _ _ _ _ _ Shared02.fact139 fact9 Shared02.fact170 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact249 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic103 _ _ _ _ _ fact69 fact247 fact248 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact250 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic89 _ _ _ Shared02.fact162 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact251 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic76 _ _ _ fact250 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact252 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic94 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact253 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic76 _ _ _ fact252 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact254 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic94 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact255 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic76 _ _ _ fact254 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact256 : ¬(PreconnectedSpace (sp3)) :=
  have _h555 : Nonempty (ℕ → Bool) := inferInstance
  have h557 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h557
  have _h556 : Nonempty (sp6) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact257 : CompactSpace (sp3) :=
  propLogic179 _ _ _ fact69 fact247 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact258 : T2Space (sp6) :=
  propLogic90 _ _ _ Shared02.fact140 fact10 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact259 : T2Space (sp3) :=
  propLogic179 _ _ _ fact36 fact258 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact260 : ¬(Finite (sp5)) :=
  have _h566 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h567 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact163 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact261 : ¬(Countable (sp5)) :=
  have _h570 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h571 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact156 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact262 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h574 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h575 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact142 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact263 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h578 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h579 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact264 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h582 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h583 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact171 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact265 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h586 : Nonempty (sp10) := inferInstance
  propLogic69 _ _ Shared02.fact155 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact266 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h589 : Nonempty (sp10) := inferInstance
  propLogic69 _ _ Shared02.fact158 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact267 : ¬(FirstCountableTopology (sp5)) :=
  have _h592 : Nonempty (sp10) := inferInstance
  propLogic69 _ _ Shared02.fact168 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact268 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic141 _ _ _ _ _ _ _ Shared02.fact173 fact25 Shared02.fact166 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact269 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic12 _ _ fact268 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact270 : ¬(SequentialSpace (sp5)) :=
  have _h599 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h600 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact30 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact271 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h603 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h604 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact25 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact272 : SeqCompactSpace (sp5) :=
  propLogic140 _ _ _ Shared02.fact157 fact33 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact273 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h609 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h610 : Nonempty (sp10) := inferInstance
  propLogic96 _ _ _ Shared02.fact166 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact274 : T2Space (sp5) :=
  propLogic140 _ _ _ Shared02.fact140 fact10 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact275 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic41 _ _ _ fact274 fact272 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact276 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h617 : Nonempty (sp10) := inferInstance
  propLogic69 _ _ Shared02.fact172 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact277 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h620 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h621 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact40 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact278 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic174 _ _ _ _ _ _ _ _ _ Shared02.fact139 Shared02.fact173 Shared02.fact163 fact14 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact279 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h626 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h627 : Nonempty (sp10) := inferInstance
  propLogic143 _ _ _ Shared02.fact169 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact280 : TopologyByExample.ScatteredSpace (sp10) :=
  propLogic136 _ _ Shared01.fact175 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact281 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic140 _ _ _ Shared02.fact146 fact280 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact282 : ZeroDimensionalSpace (sp5) :=
  propLogic140 _ _ _ Shared02.fact147 fact51 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact283 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h636 : Nonempty (sp10) := inferInstance
  propLogic69 _ _ Shared02.fact165 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact284 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h639 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h640 : Nonempty (sp10) := inferInstance
  propLogic143 _ _ _ Shared02.fact167 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact285 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h643 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h644 : Nonempty (sp10) := inferInstance
  propLogic162 _ _ _ _ _ Shared02.fact139 Shared02.fact170 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact286 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h647 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h648 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact162 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact287 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h651 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h652 : Nonempty (sp10) := inferInstance
  propLogic94 _ _ _ fact64 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact288 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h655 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h656 : Nonempty (sp10) := inferInstance
  propLogic94 _ _ _ fact63 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact289 : ¬(PreconnectedSpace (sp5)) :=
  have _h659 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h660 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared02.fact151 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact290 : CompactSpace (sp5) :=
  propLogic140 _ _ _ Shared02.fact139 fact9 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact291 : ¬(Finite (sp0)) :=
  propLogic75 _ _ _ fact72 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact292 : ¬(Countable (sp0)) :=
  propLogic75 _ _ _ fact75 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact293 : Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic167 _ _ Shared01.fact84 Shared01.fact84 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact294 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic179 _ _ _ fact6 fact293 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact295 : TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact119 Shared01.fact119 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact296 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic179 _ _ _ fact11 fact295 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact297 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic75 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact298 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic75 _ _ _ fact17 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact299 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic75 _ _ _ fact19 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact300 : ¬(FirstCountableTopology (sp0)) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact301 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic75 _ _ _ fact62 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact302 : ¬(SequentialSpace (sp0)) :=
  propLogic75 _ _ _ fact30 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact303 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic75 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact304 : TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact94 Shared01.fact94 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact305 : FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact304 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact306 : TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact305 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact307 : TopologyByExample.RadialSpace (sp0) :=
  propLogic179 _ _ _ fact88 fact306 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact308 : SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact91 Shared01.fact91 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact309 : SeqCompactSpace (sp0) :=
  propLogic179 _ _ _ fact33 fact308 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact310 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic81 _ _ _ fact98 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact311 : T2Space ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact90 Shared01.fact90 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact312 : ¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic41 _ _ _ fact311 fact308 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact313 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic180 _ _ _ fact100 fact312 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact314 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic75 _ _ _ fact14 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact315 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic75 _ _ _ fact40 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact316 : ¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic170 _ _ _ _ _ Shared01.fact86 Shared01.fact117 Shared01.fact106 Shared01.fact114 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact317 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic76 _ _ _ fact316 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact318 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic75 _ _ _ fact46 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact319 : TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact116 Shared01.fact116 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact320 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic179 _ _ _ fact280 fact319 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact321 : ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact88 Shared01.fact88 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact322 : ZeroDimensionalSpace (sp0) :=
  propLogic179 _ _ _ fact51 fact321 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact323 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic75 _ _ _ fact115 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact324 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic75 _ _ _ fact118 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact325 : CompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared01.fact86 Shared01.fact86 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact326 : ¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h736 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h737 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic172 _ _ _ Shared01.fact86 Shared01.fact113 («conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact327 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic103 _ _ _ _ _ fact9 fact325 fact326 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact328 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic75 _ _ _ fact60 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact329 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic75 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact330 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic75 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact331 : ¬(PreconnectedSpace (sp0)) :=
  have _h747 : Nonempty (sp10) := inferInstance
  have h749 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h749
  have h750 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h750
  have _h748 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact332 : CompactSpace (sp0) :=
  propLogic179 _ _ _ fact9 fact325 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact333 : T2Space (sp0) :=
  propLogic179 _ _ _ fact10 fact311 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact334 : ¬(Finite (sp6)) :=
  propLogic89 _ _ _ Shared02.fact163 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact335 : ¬(Countable (sp6)) :=
  propLogic89 _ _ _ Shared02.fact156 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact336 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic96 _ _ _ Shared02.fact166 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact337 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic90 _ _ _ Shared02.fact146 fact280 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact338 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic89 _ _ _ Shared02.fact165 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact339 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic89 _ _ _ Shared02.fact167 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact340 : ¬(PreconnectedSpace (sp6)) :=
  have _h769 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h770 : Nonempty (sp10) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact341 : ¬(Finite (sp7)) :=
  propLogic63 _ _ _ Shared01.fact106 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact342 : ¬(Countable (sp7)) :=
  propLogic63 _ _ _ Shared01.fact95 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact343 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ Shared01.fact84 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact344 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic65 _ _ _ Shared01.fact119 fact11 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact345 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic63 _ _ _ Shared01.fact97 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact346 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic63 _ _ _ Shared01.fact111 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact347 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared01.fact98 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact348 : ¬(FirstCountableTopology (sp7)) :=
  propLogic63 _ _ _ Shared01.fact96 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact349 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic61 _ _ _ fact62 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact350 : ¬(SequentialSpace (sp7)) :=
  propLogic61 _ _ _ fact30 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact351 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic61 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact352 : TopologyByExample.RadialSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact115 fact88 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact353 : SeqCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact91 fact33 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact354 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic72 _ _ _ Shared01.fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact355 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic68 _ _ _ Shared01.fact92 fact100 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact356 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic63 _ _ _ Shared01.fact114 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact357 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic61 _ _ _ fact40 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact358 : CompletelyNormalSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact87 fact237 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact359 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic63 _ _ _ Shared01.fact112 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact360 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact116 fact280 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact361 : ZeroDimensionalSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact88 fact51 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact362 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic63 _ _ _ Shared01.fact108 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact363 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic63 _ _ _ Shared01.fact110 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact364 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ Shared01.fact86 fact9 Shared01.fact113 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact365 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic63 _ _ _ Shared01.fact105 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact366 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic61 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact367 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic61 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact368 : ¬(PreconnectedSpace (sp7)) :=
  have _h827 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h828 : Nonempty (sp10) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact369 : CompactSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact86 fact9 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact370 : T2Space (sp7) :=
  propLogic65 _ _ _ Shared01.fact90 fact10 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact371 : ¬(Finite (sp9)) :=
  propLogic89 _ _ _ fact1 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact372 : ¬(Countable (sp9)) :=
  propLogic89 _ _ _ fact0 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact373 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic90 _ _ _ fact5 fact6 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact374 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic90 _ _ _ fact8 fact11 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact375 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic94 _ _ _ fact15 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact376 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic94 _ _ _ fact17 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact377 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ fact19 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact378 : ¬(FirstCountableTopology (sp9)) :=
  propLogic94 _ _ _ fact21 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact379 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic94 _ _ _ fact62 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact380 : ¬(SequentialSpace (sp9)) :=
  propLogic94 _ _ _ fact30 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact381 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic94 _ _ _ fact25 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact382 : TopologyByExample.RadialSpace (sp9) :=
  propLogic90 _ _ _ fact223 fact88 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact383 : SeqCompactSpace (sp9) :=
  propLogic90 _ _ _ fact26 fact33 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact384 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic96 _ _ _ fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact385 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic97 _ _ _ fact230 fact100 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact386 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic94 _ _ _ fact14 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact387 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic94 _ _ _ fact40 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact388 : CompletelyNormalSpace (sp9) :=
  propLogic90 _ _ _ fact229 fact237 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact389 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic94 _ _ _ fact46 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact390 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic89 _ _ _ fact48 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact391 : ZeroDimensionalSpace (sp9) :=
  propLogic90 _ _ _ fact50 fact51 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact392 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic89 _ _ _ fact54 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact393 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic89 _ _ _ fact57 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h881 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp10
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h880 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic131 (CompactSpace (sp10)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact69 fact9 fact222 fact24 h881
    exact h880
private theorem fact395 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic94 _ _ _ fact60 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact396 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic94 _ _ _ fact64 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact397 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic94 _ _ _ fact63 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact398 : ¬(PreconnectedSpace (sp9)) :=
  have _h889 : Nonempty (ℕ → Bool) := inferInstance
  have _h890 : Nonempty (sp10) := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact399 : CompactSpace (sp9) :=
  propLogic90 _ _ _ fact69 fact9 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact400 : T2Space (sp9) :=
  propLogic90 _ _ _ fact36 fact10 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact401 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact402 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact401 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
private theorem fact403 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ _ Shared01.fact179 fact402 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact404 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic69 _ _ fact403 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : ¬(PreconnectedSpace (sp10)) := by
  have h905 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (PreconnectedSpace (sp10)) → (LocallyConnectedSpace (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : PreconnectedSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp10))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp10))
  have h896 : ¬(PreconnectedSpace (sp10)) := propLogic42 (PreconnectedSpace (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (LocallyConnectedSpace (sp10)) fact24 fact404 h905
  exact h896
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact2, fact3, fact7, fact12, fact16, fact18, fact20, fact22, fact29, fact31, fact32, fact28, fact34, fact35, fact38, fact39, fact41, fact44, fact47, fact49, fact52, fact55, fact58, fact59, fact61, fact65, fact66, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact2) (dec_false fact3) (dec_true fact7) (dec_true fact12) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact29) (dec_false fact31) (dec_false fact32) (dec_false fact28) (dec_true fact34) (dec_true fact35) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact44) (dec_false fact47) (dec_false fact49) (dec_true fact52) (dec_false fact55) (dec_false fact58) (dec_false fact59) (dec_false fact61) (dec_false fact65) (dec_false fact66) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact70, fact37⟩, realises31⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact73, fact76, fact78, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact93, fact95, fact99, fact103, fact104, fact105, fact107, fact108, fact110, fact112, fact116, fact119, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact73) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact93) (dec_true fact95) (dec_true fact99) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact108) (dec_false fact110) (dec_true fact112) (dec_false fact116) (dec_false fact119) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact127, fact128⟩, realises36⟩
-- 0011000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact129, fact130, fact132, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact145, fact147, fact148, fact151, fact152, fact153, fact155, fact156, fact158, fact160, fact161, fact162, fact165, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  Core.mk_realises 1062924 (dec_false fact129) (dec_false fact130) (dec_true fact132) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact145) (dec_true fact147) (dec_true fact148) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact170, fact171⟩, realises38⟩
-- 0000001000000010000010000000: sum(beta-nat-identified-pair, measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) := ⟨fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  Core.mk_realises 1065024 (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact200, fact201⟩, realises45⟩
-- 0000000000011100010010000000: sum(cantor-set, sum(fort-two-to-c, omega-one-plus-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) := ⟨fact202, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact219, fact221, fact225, fact227, fact228, fact232, fact234, fact236, fact239, fact241, fact242, fact244, fact245, fact246, fact249, fact251, fact253, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  Core.mk_realises 1193984 (dec_false fact202) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_true fact225) (dec_true fact227) (dec_true fact228) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_true fact239) (dec_false fact241) (dec_false fact242) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact249) (dec_false fact251) (dec_false fact253) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), inferInstance, ⟨fact257, fact259⟩, realises53⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact269, fact270, fact271, fact268, fact272, fact273, fact275, fact276, fact277, fact278, fact279, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact268) (dec_true fact272) (dec_true fact273) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact290, fact274⟩, realises59⟩
-- 0011000000011100000110000000: sum(omega-one-plus-one, product(fort-uncountable, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact291, fact292, fact294, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact307, fact309, fact310, fact313, fact314, fact315, fact317, fact318, fact320, fact322, fact323, fact324, fact327, fact328, fact329, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  Core.mk_realises 1587212 (dec_false fact291) (dec_false fact292) (dec_true fact294) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact307) (dec_true fact309) (dec_true fact310) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_true fact320) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact332, fact333⟩, realises66⟩
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact334, fact335, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact218, fact220, fact224, fact226, fact336, fact231, fact233, fact235, fact238, fact240, fact337, fact243, fact338, fact339, fact248, fact250, fact252, fact254, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact334) (dec_false fact335) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact216) (dec_false fact218) (dec_false fact220) (dec_true fact224) (dec_true fact226) (dec_true fact336) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_true fact238) (dec_false fact240) (dec_true fact337) (dec_true fact243) (dec_false fact338) (dec_false fact339) (dec_false fact248) (dec_false fact250) (dec_false fact252) (dec_false fact254) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact247, fact258⟩, realises70⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact369, fact370⟩, realises71⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact399, fact400⟩, realises87⟩
-- 0011000000011100010110010000: omega-one-plus-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(Finite (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Countable (OnePoint TopologyByExample.OmegaOne))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.OmegaOne))) := ⟨fact72, fact75, fact6, fact11, fact15, fact17, fact19, fact21, fact62, fact30, fact25, fact88, fact33, fact98, fact100, fact14, fact40, fact237, fact46, fact280, fact51, fact115, fact118, fact24, fact60, fact64, fact63, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow (OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  Core.mk_realises 10106892 (dec_false fact72) (dec_false fact75) (dec_true fact6) (dec_true fact11) (dec_false fact15) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact62) (dec_false fact30) (dec_false fact25) (dec_true fact88) (dec_true fact33) (dec_true fact98) (dec_false fact100) (dec_false fact14) (dec_false fact40) (dec_true fact237) (dec_false fact46) (dec_true fact280) (dec_true fact51) (dec_false fact115) (dec_false fact118) (dec_true fact24) (dec_false fact60) (dec_false fact64) (dec_false fact63) (dec_false fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, ⟨fact9, fact10⟩, realises91⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
