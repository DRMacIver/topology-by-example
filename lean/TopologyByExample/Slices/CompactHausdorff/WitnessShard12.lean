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
private theorem fact0 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic12 _ _ Shared02.fact195 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1 : ¬(SecondCountableTopology (sp10)) :=
  propLogic68 _ _ fact0 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact2 : ¬(SecondCountableTopology (sp8)) :=
  have _h7 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ fact1 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact3 : ¬(Finite (sp8)) :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp8)))
private theorem fact4 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact5 : ¬(Countable (sp8)) :=
  have _h11 : Nonempty (ℕ → Bool) := inferInstance
  have _h12 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ fact4 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact6 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact7 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact6 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact8 : Cardinal.mk (sp10) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact9 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic139 _ _ _ fact7 fact8 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)) (h1 := h1) (h2 := h2))
private theorem fact10 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact11 : CompactSpace (sp10) :=
  propLogic90 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact12 : T2Space (sp10) :=
  propLogic91 _ _ _ Shared02.fact196 Shared02.fact199 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact13 : TopologyByExample.WeightAtMostContinuum (sp10) :=
  propLogic26 _ _ _ _ fact11 fact12 fact8 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp10)) (h3 := h3))
private theorem fact14 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic139 _ _ _ fact10 fact13 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact15 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
private theorem fact16 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic68 _ _ fact15 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic12 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp10)))
private theorem fact18 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h33 : Nonempty (ℕ → Bool) := inferInstance
  have _h34 : Nonempty (sp10) := inferInstance
  propLogic93 _ _ _ fact17 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact19 : ¬(TopologicalSpace.SeparableSpace (sp10)) :=
  propLogic138 _ _ Shared02.fact195 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact20 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h39 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ fact19 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact21 : ¬(∀ S : Set (Set (sp10)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic138 _ _ Shared02.fact188 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact22 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h44 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ fact21 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact23 : ¬(FirstCountableTopology (sp10)) :=
  propLogic92 _ _ _ Shared02.fact197 Shared02.fact192 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact24 : ¬(FirstCountableTopology (sp8)) :=
  have _h49 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ fact23 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact25 : T1Space (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact170 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact26 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := by
  have h56 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp10)) → (FirstCountableTopology (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp10))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp10))
  have h55 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := propLogic6 (TopologyByExample.CountablyTightSpace (sp10)) (FirstCountableTopology (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) fact26 fact23 h56
  exact h55
private theorem fact28 : SeqCompactSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact29 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact30 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 _ _ _ fact28 fact29 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact31 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic140 _ _ _ _ _ _ _ fact25 fact27 fact30 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact32 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic12 _ _ fact31 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact33 : ¬(SequentialSpace (sp10)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact34 : ¬(SequentialSpace (sp8)) :=
  have _h66 : Nonempty (ℕ → Bool) := inferInstance
  have _h67 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact33 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact35 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  have _h70 : Nonempty (ℕ → Bool) := inferInstance
  have _h71 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact27 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact36 : SeqCompactSpace (sp10) :=
  propLogic94 _ _ Shared02.fact191 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact37 : SeqCompactSpace (sp8) :=
  propLogic139 _ _ _ fact28 fact36 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact38 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h78 : Nonempty (ℕ → Bool) := inferInstance
  have _h79 : Nonempty (sp10) := inferInstance
  propLogic95 _ _ _ fact30 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact39 : T2Space (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact169 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact40 : T2Space (sp8) :=
  propLogic139 _ _ _ fact39 fact12 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact41 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic17 _ _ _ fact40 fact37 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact42 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h88 : Nonempty (ℕ → Bool) := inferInstance
  propLogic68 _ _ fact16 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact43 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp10)) :=
  propLogic68 _ _ Shared02.fact193 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact44 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h93 : Nonempty (ℕ → Bool) := inferInstance
  have _h94 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact43 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact45 : FirstCountableTopology (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact163 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact46 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic81 _ _ Shared03.fact153 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact47 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic82 _ _ _ _ _ _ _ _ _ fact16 fact25 fact45 fact46 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ Shared02.fact195 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace (sp10)) :=
  propLogic138 _ _ fact48 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h107 : Nonempty (ℕ → Bool) := inferInstance
  have _h108 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic81 _ _ Shared03.fact153 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h113 : Nonempty (ℕ → Bool) := inferInstance
  have _h114 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact53 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact151 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact54 : ZeroDimensionalSpace (sp10) :=
  propLogic98 _ _ _ Shared02.fact200 Shared02.fact199 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact55 : ZeroDimensionalSpace (sp8) :=
  propLogic139 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact56 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact28 fact29 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact57 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact39 fact56 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact58 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h127 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ fact57 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact59 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact152 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact60 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact59 fact39 fact30 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact61 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h134 : Nonempty (ℕ → Bool) := inferInstance
  have _h135 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ fact60 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h138 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (CompletelyNormalSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp8))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp8))
  have h137 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic0 (CompletelyNormalSpace (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) fact47 h138
  exact h137
private theorem fact63 : ¬(TopologyByExample.DyadicSpace (sp10)) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp10)))
private theorem fact64 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h142 : Nonempty (ℕ → Bool) := inferInstance
  have _h143 : Nonempty (sp10) := inferInstance
  propLogic93 _ _ _ fact63 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact65 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic12 _ _ fact33 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact66 : ¬(TopologyByExample.CorsonCompactSpace (sp10)) :=
  propLogic12 _ _ fact65 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp10)))
private theorem fact67 : ¬(TopologyByExample.EberleinCompactSpace (sp10)) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp10)))
private theorem fact68 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  have _h152 : Nonempty (ℕ → Bool) := inferInstance
  have _h153 : Nonempty (sp10) := inferInstance
  propLogic93 _ _ _ fact67 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact69 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  have _h156 : Nonempty (ℕ → Bool) := inferInstance
  have _h157 : Nonempty (sp10) := inferInstance
  propLogic93 _ _ _ fact66 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact70 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic87 _ _ Shared03.fact154 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact71 : ¬(PreconnectedSpace (sp8)) :=
  have _h162 : Nonempty (ℕ → Bool) := inferInstance
  have _h163 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ fact70 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact72 : CompactSpace (ℕ → Bool) :=
  propLogic77 _ _ Shared03.fact149 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact73 : CompactSpace (sp8) :=
  propLogic139 _ _ _ fact72 fact11 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact74 : ¬(Finite (sp10)) :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp10)))
private theorem fact75 : ¬(Finite (sp2)) :=
  propLogic88 _ _ _ fact74 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact76 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic88 _ _ _ fact19 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact77 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact76 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact78 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h179 : Nonempty (ℕ → Bool) := inferInstance
  have _h180 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic93 _ _ _ Shared02.fact119 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact79 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic93 _ _ _ fact78 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact80 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h185 : Nonempty (ℕ → Bool) := inferInstance
  have _h186 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic93 _ _ _ Shared02.fact118 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact81 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic93 _ _ _ fact80 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact82 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic88 _ _ _ fact17 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact83 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ fact21 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact84 : ¬(FirstCountableTopology (sp2)) :=
  propLogic88 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact85 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic88 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact86 : ¬(SequentialSpace (sp2)) :=
  propLogic88 _ _ _ fact33 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact87 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic88 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.RadialSpace (sp10) := by
  first
  | infer_instance
  |
    have h203 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp10)) := by
      clear * - 
      let X : Type _ := sp10
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp10))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp10))
    have h202 : TopologyByExample.RadialSpace (sp10) := propLogic7 (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (TopologyByExample.RadialSpace (sp10)) fact26 h203
    exact h202
private theorem fact89 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact157 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact90 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic139 _ _ _ fact89 Shared02.fact115 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact92 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact93 : TopologyByExample.RadialSpace (sp2) :=
  propLogic89 _ _ _ fact88 fact92 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact94 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic139 _ _ _ fact28 Shared02.fact134 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : SeqCompactSpace (sp2) :=
  propLogic89 _ _ _ fact36 fact94 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h221 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h220 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic15 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) Shared02.fact186 Shared02.fact190 h221
    exact h220
private theorem fact97 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic0 _ _ Shared02.fact185 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact98 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic23 _ _ _ fact96 fact97 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
private theorem fact99 : TopologyByExample.HasNontrivialConvergentSequence (sp10) :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact100 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic95 _ _ _ fact99 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact101 : ¬(TopologyByExample.ContainsBetaNat (sp10)) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (sp10)))
private theorem fact102 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic139 _ _ _ fact39 Shared02.fact117 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic17 _ _ _ fact102 fact94 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact104 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic96 _ _ _ fact101 fact103 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact105 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic88 _ _ _ fact16 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact106 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic88 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact107 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic82 _ _ _ _ _ _ _ _ _ Shared02.fact149 fact25 fact45 fact46 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic93 _ _ _ fact107 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact109 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic88 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact110 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h247 : Nonempty (ℕ → Bool) := inferInstance
  have _h248 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic88 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic93 _ _ _ fact110 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact112 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic139 _ _ _ fact53 Shared02.fact124 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : ZeroDimensionalSpace (sp2) :=
  propLogic89 _ _ _ fact54 fact112 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact114 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic22 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact115 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ Shared02.fact196 fact114 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact116 : ¬(ExtremallyDisconnected (sp10)) :=
  propLogic68 _ _ fact115 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem fact117 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic88 _ _ _ fact116 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact118 : CompletelyRegularSpace (sp10) :=
  propLogic147 _ _ _ _ Shared02.fact196 Shared02.fact199 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp10)) :=
  propLogic9 _ _ _ _ fact118 fact12 fact99 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp10)))
private theorem fact120 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic88 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact121 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic139 _ _ _ fact72 Shared02.fact116 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact122 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h273 : Nonempty (ℕ → Bool) := inferInstance
  have _h274 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic148 _ _ _ _ _ Shared02.fact116 Shared02.fact147 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact123 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ fact11 fact121 fact122 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact124 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic88 _ _ _ fact63 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact125 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic88 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact126 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic88 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact127 : ¬(PreconnectedSpace (sp2)) :=
  have _h284 : Nonempty (sp10) := inferInstance
  have h286 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h286
  have h287 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h287
  have _h285 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact128 : CompactSpace (sp2) :=
  propLogic89 _ _ _ fact11 fact121 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact129 : T2Space (sp2) :=
  propLogic89 _ _ _ fact12 fact102 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact130 : ¬(Finite (sp4)) :=
  propLogic88 _ _ _ fact74 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact131 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic88 _ _ _ fact19 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact132 : ¬(Countable (sp4)) :=
  propLogic12 _ _ fact131 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact133 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic139 _ _ _ fact7 Shared00.fact40 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact134 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic89 _ _ _ fact8 fact133 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact135 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic139 _ _ _ fact10 Shared00.fact73 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact136 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic89 _ _ _ fact13 fact135 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic88 _ _ _ fact17 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact138 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ fact21 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact139 : ¬(FirstCountableTopology (sp4)) :=
  propLogic88 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact140 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic88 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact141 : ¬(SequentialSpace (sp4)) :=
  propLogic88 _ _ _ fact33 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact142 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic88 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact143 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic139 _ _ _ fact89 Shared00.fact49 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact144 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact145 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact146 : TopologyByExample.RadialSpace (sp4) :=
  propLogic89 _ _ _ fact88 fact145 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact147 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic139 _ _ _ fact28 Shared00.fact46 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact148 : SeqCompactSpace (sp4) :=
  propLogic89 _ _ _ fact36 fact147 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact149 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic95 _ _ _ fact99 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact150 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic139 _ _ _ fact39 Shared00.fact45 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact151 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact150 fact147 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact152 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic96 _ _ _ fact101 fact151 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact153 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic88 _ _ _ fact16 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact154 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic88 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact155 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic82 _ _ _ _ _ _ _ _ _ Shared00.fact68 fact25 fact45 fact46 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact156 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic93 _ _ _ fact155 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact157 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic88 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact158 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h351 : Nonempty (ℕ → Bool) := inferInstance
  have _h352 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic88 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic93 _ _ _ fact158 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact160 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic139 _ _ _ fact53 Shared00.fact43 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact161 : ZeroDimensionalSpace (sp4) :=
  propLogic89 _ _ _ fact54 fact160 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact162 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic88 _ _ _ fact116 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact163 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic88 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact164 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic139 _ _ _ fact72 Shared00.fact41 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact165 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h367 : Nonempty (ℕ → Bool) := inferInstance
  have _h368 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic148 _ _ _ _ _ Shared00.fact41 Shared00.fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact166 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic120 _ _ _ _ _ fact11 fact164 fact165 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic88 _ _ _ fact63 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic88 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact169 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic88 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact170 : ¬(PreconnectedSpace (sp4)) :=
  have _h378 : Nonempty (sp10) := inferInstance
  have h380 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h380
  have h381 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h381
  have _h379 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact171 : CompactSpace (sp4) :=
  propLogic89 _ _ _ fact11 fact164 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact172 : T2Space (sp4) :=
  propLogic89 _ _ _ fact12 fact150 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact173 : ¬(Finite (sp1)) :=
  propLogic62 _ _ _ Shared01.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact174 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic60 _ _ _ Shared00.fact208 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact175 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact174 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact176 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic62 _ _ _ Shared01.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact177 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic60 _ _ _ Shared00.fact212 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact55 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact179 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic64 _ _ _ Shared01.fact44 Shared00.fact203 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact180 : ¬(FirstCountableTopology (sp1)) :=
  propLogic62 _ _ _ Shared01.fact58 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact181 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact182 : ¬(SequentialSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact65 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact183 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact47 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact184 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact63 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact185 : ¬(SeqCompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact62 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact186 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp1)) :=
  propLogic67 _ _ _ Shared01.fact52 Shared00.fact207 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact187 : TopologyByExample.ContainsBetaNat (sp1) :=
  propLogic71 _ _ _ Shared01.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact188 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact54 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact189 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact59 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact190 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact191 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact60 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact192 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact64 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact193 : ZeroDimensionalSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact66 Shared00.fact213 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact194 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic62 _ _ _ Shared01.fact57 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact195 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact50 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact196 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic85 _ _ _ _ _ Shared01.fact40 Shared00.fact202 Shared01.fact61 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact197 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact53 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact198 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact56 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact199 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact200 : ¬(PreconnectedSpace (sp1)) :=
  have _h442 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h443 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact201 : CompactSpace (sp1) :=
  propLogic64 _ _ _ Shared01.fact40 Shared00.fact202 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact202 : T2Space (sp1) :=
  propLogic64 _ _ _ Shared01.fact42 Shared00.fact205 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact203 : ¬(Finite (sp3)) :=
  propLogic75 _ _ _ fact29 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact204 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic88 _ _ _ Shared02.fact132 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact205 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic76 _ _ _ fact204 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact206 : ¬(Countable (sp3)) :=
  propLogic12 _ _ fact205 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact207 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic88 _ _ _ Shared02.fact119 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact208 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic76 _ _ _ fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact209 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic88 _ _ _ Shared02.fact118 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact210 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic76 _ _ _ fact209 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic88 _ _ _ Shared02.fact148 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact212 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic76 _ _ _ fact211 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact213 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic88 _ _ _ Shared02.fact135 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact214 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ fact213 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact215 : ¬(FirstCountableTopology (sp6)) :=
  propLogic88 _ _ _ Shared02.fact145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact216 : ¬(FirstCountableTopology (sp3)) :=
  propLogic76 _ _ _ fact215 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact217 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic93 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact218 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic76 _ _ _ fact217 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact219 : ¬(SequentialSpace (sp6)) :=
  propLogic93 _ _ _ fact33 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact220 : ¬(SequentialSpace (sp3)) :=
  propLogic76 _ _ _ fact219 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact221 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic93 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact222 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic76 _ _ _ fact221 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact223 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h491 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h490 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic7 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact223 h491
    exact h490
private theorem fact225 : TopologyByExample.RadialSpace (sp6) :=
  propLogic89 _ _ _ Shared02.fact131 fact88 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact226 : TopologyByExample.RadialSpace (sp3) :=
  propLogic179 _ _ _ fact224 fact225 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact227 : SeqCompactSpace (sp6) :=
  propLogic89 _ _ _ Shared02.fact134 fact36 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact228 : SeqCompactSpace (sp3) :=
  propLogic179 _ _ _ fact28 fact227 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact229 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic80 _ _ _ fact30 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h504 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h503 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact223 h504
    exact h503
private theorem fact231 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact232 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic96 _ _ _ Shared02.fact129 fact101 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact233 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic180 _ _ _ fact231 fact232 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact234 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic88 _ _ _ Shared02.fact149 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact235 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic76 _ _ _ fact234 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact236 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic93 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact237 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic76 _ _ _ fact236 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact238 : CompletelyNormalSpace (sp10) :=
  propLogic97 _ _ _ _ Shared02.fact187 Shared02.fact196 Shared02.fact199 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact239 : CompletelyNormalSpace (sp6) :=
  propLogic89 _ _ _ Shared02.fact121 fact238 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact240 : CompletelyNormalSpace (sp3) :=
  propLogic179 _ _ _ fact230 fact239 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact241 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic88 _ _ _ Shared02.fact146 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact242 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic76 _ _ _ fact241 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact243 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic75 _ _ _ fact51 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact244 : ZeroDimensionalSpace (sp6) :=
  propLogic89 _ _ _ Shared02.fact124 fact54 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact245 : ZeroDimensionalSpace (sp3) :=
  propLogic179 _ _ _ fact53 fact244 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact246 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic75 _ _ _ fact57 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact247 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic75 _ _ _ fact60 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact248 : CompactSpace (sp6) :=
  propLogic89 _ _ _ Shared02.fact116 fact11 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact249 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic99 _ _ _ _ _ Shared02.fact116 fact11 Shared02.fact147 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact250 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ fact72 fact248 fact249 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact251 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic88 _ _ _ Shared02.fact139 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact252 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic76 _ _ _ fact251 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact253 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic93 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact254 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic76 _ _ _ fact253 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact255 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic93 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact256 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic76 _ _ _ fact255 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact257 : ¬(PreconnectedSpace (sp3)) :=
  have _h556 : Nonempty (ℕ → Bool) := inferInstance
  have h558 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h558
  have _h557 : Nonempty (sp6) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact258 : CompactSpace (sp3) :=
  propLogic179 _ _ _ fact72 fact248 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact259 : T2Space (sp6) :=
  propLogic89 _ _ _ Shared02.fact117 fact12 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact260 : T2Space (sp3) :=
  propLogic179 _ _ _ fact39 fact259 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp6)))
private theorem fact261 : ¬(SecondCountableTopology (sp5)) :=
  have _h568 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ Shared02.fact126 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact262 : ¬(Finite (sp5)) :=
  propLogic12 _ _ fact261 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact263 : ¬(Countable (sp5)) :=
  have _h572 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h573 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ Shared02.fact133 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact264 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h576 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h577 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ Shared02.fact119 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact265 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  have _h580 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h581 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ Shared02.fact118 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact266 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h584 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h585 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ Shared02.fact148 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact267 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h588 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ Shared02.fact132 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact268 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h591 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ Shared02.fact135 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact269 : ¬(FirstCountableTopology (sp5)) :=
  have _h594 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ Shared02.fact145 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact270 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  propLogic140 _ _ _ _ _ _ _ Shared02.fact150 fact27 Shared02.fact143 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact271 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic12 _ _ fact270 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact272 : ¬(SequentialSpace (sp5)) :=
  have _h601 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h602 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact33 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact273 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h605 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h606 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact27 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact274 : SeqCompactSpace (sp5) :=
  propLogic139 _ _ _ Shared02.fact134 fact36 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact275 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h611 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h612 : Nonempty (sp10) := inferInstance
  propLogic95 _ _ _ Shared02.fact143 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact276 : T2Space (sp5) :=
  propLogic139 _ _ _ Shared02.fact117 fact12 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact277 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic17 _ _ _ fact276 fact274 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact278 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h619 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ Shared02.fact149 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact279 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h622 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h623 : Nonempty (sp10) := inferInstance
  propLogic141 _ _ _ fact43 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact280 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic174 _ _ _ _ _ _ _ _ _ Shared02.fact116 Shared02.fact150 Shared02.fact140 fact16 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact281 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h628 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h629 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ Shared02.fact146 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact282 : TopologyByExample.ScatteredSpace (sp10) :=
  propLogic135 _ _ Shared02.fact194 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact283 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic139 _ _ _ Shared02.fact123 fact282 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact284 : ZeroDimensionalSpace (sp5) :=
  propLogic139 _ _ _ Shared02.fact124 fact54 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact285 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h638 : Nonempty (sp10) := inferInstance
  propLogic68 _ _ Shared02.fact142 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact286 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h641 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h642 : Nonempty (sp10) := inferInstance
  propLogic142 _ _ _ Shared02.fact144 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact287 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h645 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h646 : Nonempty (sp10) := inferInstance
  propLogic162 _ _ _ _ _ Shared02.fact116 Shared02.fact147 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact288 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h649 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h650 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ Shared02.fact139 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact289 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h653 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h654 : Nonempty (sp10) := inferInstance
  propLogic93 _ _ _ fact67 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact290 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h657 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h658 : Nonempty (sp10) := inferInstance
  propLogic93 _ _ _ fact66 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact291 : ¬(PreconnectedSpace (sp5)) :=
  have _h661 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h662 : Nonempty (sp10) := inferInstance
  propLogic88 _ _ _ Shared02.fact128 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact292 : CompactSpace (sp5) :=
  propLogic139 _ _ _ Shared02.fact116 fact11 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact293 : ¬(Finite (sp0)) :=
  propLogic75 _ _ _ fact74 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact294 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic75 _ _ _ fact19 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact295 : ¬(Countable (sp0)) :=
  propLogic12 _ _ fact294 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact296 : Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic167 _ _ Shared00.fact40 Shared00.fact40 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact297 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic179 _ _ _ fact8 fact296 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact298 : TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact73 Shared00.fact73 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact299 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic179 _ _ _ fact13 fact298 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact300 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic75 _ _ _ fact17 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact301 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact302 : ¬(FirstCountableTopology (sp0)) :=
  propLogic75 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact303 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic75 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact304 : ¬(SequentialSpace (sp0)) :=
  propLogic75 _ _ _ fact33 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact305 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic75 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact306 : TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact49 Shared00.fact49 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact307 : FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact306 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact308 : TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ fact307 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact309 : TopologyByExample.RadialSpace (sp0) :=
  propLogic179 _ _ _ fact88 fact308 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact310 : SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact46 Shared00.fact46 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact311 : SeqCompactSpace (sp0) :=
  propLogic179 _ _ _ fact36 fact310 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact312 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic80 _ _ _ fact99 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact313 : T2Space ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact45 Shared00.fact45 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact314 : ¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact313 fact310 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact315 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic180 _ _ _ fact101 fact314 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact316 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic75 _ _ _ fact16 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact317 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic75 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact318 : ¬(CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic170 _ _ _ _ _ Shared00.fact41 Shared00.fact71 Shared00.fact60 Shared00.fact68 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact319 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic76 _ _ _ fact318 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact320 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic75 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact321 : TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact70 Shared00.fact70 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact322 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic179 _ _ _ fact282 fact321 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact323 : ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact43 Shared00.fact43 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact324 : ZeroDimensionalSpace (sp0) :=
  propLogic179 _ _ _ fact54 fact323 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact325 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic75 _ _ _ fact116 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact326 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic75 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact327 : CompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic167 _ _ Shared00.fact41 Shared00.fact41 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact328 : ¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h738 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h739 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic172 _ _ _ Shared00.fact41 Shared00.fact67 («conditional_rule.product-linearly-orderable-compact-factors» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact329 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic102 _ _ _ _ _ fact11 fact327 fact328 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact330 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic75 _ _ _ fact63 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact331 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic75 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact332 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic75 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact333 : ¬(PreconnectedSpace (sp0)) :=
  have _h749 : Nonempty (sp10) := inferInstance
  have h751 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h751
  have h752 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h752
  have _h750 : Nonempty ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact334 : CompactSpace (sp0) :=
  propLogic179 _ _ _ fact11 fact327 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact335 : T2Space (sp0) :=
  propLogic179 _ _ _ fact12 fact313 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact336 : ¬(Finite (sp6)) :=
  propLogic88 _ _ _ Shared02.fact140 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact337 : ¬(Countable (sp6)) :=
  propLogic12 _ _ fact204 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact338 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic95 _ _ _ Shared02.fact143 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact339 : TopologyByExample.ScatteredSpace (sp6) :=
  propLogic89 _ _ _ Shared02.fact123 fact282 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact340 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic88 _ _ _ Shared02.fact142 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact341 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic88 _ _ _ Shared02.fact144 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact342 : ¬(PreconnectedSpace (sp6)) :=
  have _h771 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h772 : Nonempty (sp10) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact343 : ¬(Finite (sp7)) :=
  propLogic62 _ _ _ Shared00.fact60 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact344 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact65 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact345 : ¬(Countable (sp7)) :=
  propLogic12 _ _ fact344 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact346 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic64 _ _ _ Shared00.fact40 fact8 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact347 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic64 _ _ _ Shared00.fact73 fact13 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact348 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact51 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact349 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic62 _ _ _ Shared00.fact52 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact350 : ¬(FirstCountableTopology (sp7)) :=
  propLogic62 _ _ _ Shared00.fact50 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact351 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic60 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact352 : ¬(SequentialSpace (sp7)) :=
  propLogic60 _ _ _ fact33 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact353 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic60 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact354 : TopologyByExample.RadialSpace (sp7) :=
  propLogic64 _ _ _ Shared00.fact69 fact88 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact355 : SeqCompactSpace (sp7) :=
  propLogic64 _ _ _ Shared00.fact46 fact36 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact356 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic71 _ _ _ Shared00.fact63 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact357 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic67 _ _ _ Shared00.fact47 fact101 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact358 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact68 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact359 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic60 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact360 : CompletelyNormalSpace (sp7) :=
  propLogic64 _ _ _ Shared00.fact42 fact238 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact361 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact66 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact362 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic64 _ _ _ Shared00.fact70 fact282 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact363 : ZeroDimensionalSpace (sp7) :=
  propLogic64 _ _ _ Shared00.fact43 fact54 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact364 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic62 _ _ _ Shared00.fact62 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact365 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact64 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact366 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic85 _ _ _ _ _ Shared00.fact41 fact11 Shared00.fact67 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact367 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact59 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact368 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic60 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact369 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic60 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact370 : ¬(PreconnectedSpace (sp7)) :=
  have _h829 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h830 : Nonempty (sp10) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact371 : CompactSpace (sp7) :=
  propLogic64 _ _ _ Shared00.fact41 fact11 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact372 : T2Space (sp7) :=
  propLogic64 _ _ _ Shared00.fact45 fact12 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact373 : ¬(Finite (sp9)) :=
  propLogic88 _ _ _ fact29 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact374 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic93 _ _ _ fact19 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact375 : ¬(Countable (sp9)) :=
  propLogic12 _ _ fact374 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp9)))
private theorem fact376 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic89 _ _ _ fact7 fact8 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact377 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic89 _ _ _ fact10 fact13 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact378 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic93 _ _ _ fact17 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact379 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic93 _ _ _ fact21 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact380 : ¬(FirstCountableTopology (sp9)) :=
  propLogic93 _ _ _ fact23 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact381 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic93 _ _ _ fact65 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact382 : ¬(SequentialSpace (sp9)) :=
  propLogic93 _ _ _ fact33 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact383 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic93 _ _ _ fact27 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact384 : TopologyByExample.RadialSpace (sp9) :=
  propLogic89 _ _ _ fact224 fact88 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact385 : SeqCompactSpace (sp9) :=
  propLogic89 _ _ _ fact28 fact36 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact386 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic95 _ _ _ fact30 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact387 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic96 _ _ _ fact231 fact101 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact388 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic93 _ _ _ fact16 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact389 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic93 _ _ _ fact43 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact390 : CompletelyNormalSpace (sp9) :=
  propLogic89 _ _ _ fact230 fact238 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact391 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic93 _ _ _ fact49 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact392 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic88 _ _ _ fact51 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact393 : ZeroDimensionalSpace (sp9) :=
  propLogic89 _ _ _ fact53 fact54 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact394 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic88 _ _ _ fact57 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact395 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic88 _ _ _ fact60 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h883 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp10
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h882 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic130 (CompactSpace (sp10)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact72 fact11 fact223 fact26 h883
    exact h882
private theorem fact397 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic93 _ _ _ fact63 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact398 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic93 _ _ _ fact67 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact399 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic93 _ _ _ fact66 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact400 : ¬(PreconnectedSpace (sp9)) :=
  have _h891 : Nonempty (ℕ → Bool) := inferInstance
  have _h892 : Nonempty (sp10) := inferInstance
  propLogic70 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact401 : CompactSpace (sp9) :=
  propLogic89 _ _ _ fact72 fact11 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact402 : T2Space (sp9) :=
  propLogic89 _ _ _ fact39 fact12 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact403 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic12 _ _ Shared02.fact195 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact404 : ¬(Countable (sp10)) :=
  propLogic138 _ _ fact403 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact405 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact406 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact405 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
private theorem fact407 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ _ Shared02.fact198 fact406 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact408 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic68 _ _ fact407 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact409 : ¬(PreconnectedSpace (sp10)) := by
  have h911 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (PreconnectedSpace (sp10)) → (LocallyConnectedSpace (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : PreconnectedSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp10))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp10))
  have h902 : ¬(PreconnectedSpace (sp10)) := propLogic18 (PreconnectedSpace (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (LocallyConnectedSpace (sp10)) fact26 fact408 h911
  exact h902
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact3, fact5, fact9, fact14, fact18, fact20, fact22, fact24, fact32, fact34, fact35, fact31, fact37, fact38, fact41, fact42, fact44, fact47, fact50, fact52, fact55, fact58, fact61, fact62, fact64, fact68, fact69, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact3) (dec_false fact5) (dec_true fact9) (dec_true fact14) (dec_false fact18) (dec_false fact20) (dec_false fact22) (dec_false fact24) (dec_false fact32) (dec_false fact34) (dec_false fact35) (dec_false fact31) (dec_true fact37) (dec_true fact38) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact47) (dec_false fact50) (dec_false fact52) (dec_true fact55) (dec_false fact58) (dec_false fact61) (dec_false fact62) (dec_false fact64) (dec_false fact68) (dec_false fact69) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact73, fact40⟩, realises31⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact75, fact77, fact79, fact81, fact82, fact76, fact83, fact84, fact85, fact86, fact87, fact93, fact95, fact100, fact104, fact105, fact106, fact108, fact109, fact111, fact113, fact117, fact120, fact123, fact124, fact125, fact126, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_false fact82) (dec_false fact76) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact93) (dec_true fact95) (dec_true fact100) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact109) (dec_false fact111) (dec_true fact113) (dec_false fact117) (dec_false fact120) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact128, fact129⟩, realises36⟩
-- 0011000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact130, fact132, fact134, fact136, fact137, fact131, fact138, fact139, fact140, fact141, fact142, fact146, fact148, fact149, fact152, fact153, fact154, fact156, fact157, fact159, fact161, fact162, fact163, fact166, fact167, fact168, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  Core.mk_realises 1062924 (dec_false fact130) (dec_false fact132) (dec_true fact134) (dec_true fact136) (dec_false fact137) (dec_false fact131) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact146) (dec_true fact148) (dec_true fact149) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact171, fact172⟩, realises38⟩
-- 0000001000000010000010000000: sum(beta-nat-identified-pair, measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) := ⟨fact173, fact175, fact176, fact177, fact178, fact174, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  Core.mk_realises 1065024 (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact174) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact201, fact202⟩, realises45⟩
-- 0000000000011100010010000000: sum(cantor-set, sum(fort-two-to-c, omega-one-plus-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) := ⟨fact203, fact206, fact208, fact210, fact212, fact205, fact214, fact216, fact218, fact220, fact222, fact226, fact228, fact229, fact233, fact235, fact237, fact240, fact242, fact243, fact245, fact246, fact247, fact250, fact252, fact254, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  Core.mk_realises 1193984 (dec_false fact203) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact205) (dec_false fact214) (dec_false fact216) (dec_false fact218) (dec_false fact220) (dec_false fact222) (dec_true fact226) (dec_true fact228) (dec_true fact229) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_true fact240) (dec_false fact242) (dec_false fact243) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact250) (dec_false fact252) (dec_false fact254) (dec_false fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), inferInstance, ⟨fact258, fact260⟩, realises53⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact271, fact272, fact273, fact270, fact274, fact275, fact277, fact278, fact279, fact280, fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact270) (dec_true fact274) (dec_true fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact283) (dec_true fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact292, fact276⟩, realises59⟩
-- 0011000000011100000110000000: sum(omega-one-plus-one, product(fort-uncountable, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact293, fact295, fact297, fact299, fact300, fact294, fact301, fact302, fact303, fact304, fact305, fact309, fact311, fact312, fact315, fact316, fact317, fact319, fact320, fact322, fact324, fact325, fact326, fact329, fact330, fact331, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  Core.mk_realises 1587212 (dec_false fact293) (dec_false fact295) (dec_true fact297) (dec_true fact299) (dec_false fact300) (dec_false fact294) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact309) (dec_true fact311) (dec_true fact312) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_false fact320) (dec_true fact322) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587212 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((OnePoint (WithDiscreteTopology ℝ)) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact334, fact335⟩, realises66⟩
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact336, fact337, fact207, fact209, fact211, fact204, fact213, fact215, fact217, fact219, fact221, fact225, fact227, fact338, fact232, fact234, fact236, fact239, fact241, fact339, fact244, fact340, fact341, fact249, fact251, fact253, fact255, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact336) (dec_false fact337) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact204) (dec_false fact213) (dec_false fact215) (dec_false fact217) (dec_false fact219) (dec_false fact221) (dec_true fact225) (dec_true fact227) (dec_true fact338) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_true fact239) (dec_false fact241) (dec_true fact339) (dec_true fact244) (dec_false fact340) (dec_false fact341) (dec_false fact249) (dec_false fact251) (dec_false fact253) (dec_false fact255) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact248, fact259⟩, realises70⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact343, fact345, fact346, fact347, fact348, fact344, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false fact343) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348) (dec_false fact344) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact371, fact372⟩, realises71⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact373, fact375, fact376, fact377, fact378, fact374, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact373) (dec_false fact375) (dec_true fact376) (dec_true fact377) (dec_false fact378) (dec_false fact374) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact401, fact402⟩, realises87⟩
-- 0011000000011100010110010000: omega-one-plus-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(Finite (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Countable (OnePoint TopologyByExample.OmegaOne))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.OmegaOne))) := ⟨fact74, fact404, fact8, fact13, fact17, fact19, fact21, fact23, fact65, fact33, fact27, fact88, fact36, fact99, fact101, fact16, fact43, fact238, fact49, fact282, fact54, fact116, fact119, fact26, fact63, fact67, fact66, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow (OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  Core.mk_realises 10106892 (dec_false fact74) (dec_false fact404) (dec_true fact8) (dec_true fact13) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact23) (dec_false fact65) (dec_false fact33) (dec_false fact27) (dec_true fact88) (dec_true fact36) (dec_true fact99) (dec_false fact101) (dec_false fact16) (dec_false fact43) (dec_true fact238) (dec_false fact49) (dec_true fact282) (dec_true fact54) (dec_false fact116) (dec_false fact119) (dec_true fact26) (dec_false fact63) (dec_false fact67) (dec_false fact66) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, ⟨fact11, fact12⟩, realises91⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
