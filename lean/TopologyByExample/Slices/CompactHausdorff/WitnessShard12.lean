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
private theorem fact0 : ¬(SecondCountableTopology (sp4)) :=
  have _h3 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ Shared00.fact100 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact1 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact2 : ¬(Countable (sp4)) :=
  have _h7 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h8 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ Shared00.fact107 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact3 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h11 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h12 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ Shared00.fact93 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact4 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h15 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h16 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ Shared00.fact92 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h19 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h20 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ Shared00.fact122 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact6 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h23 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ Shared00.fact106 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact7 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h26 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ Shared00.fact109 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact8 : ¬(FirstCountableTopology (sp4)) :=
  have _h29 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ Shared00.fact119 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact9 : ∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
private theorem fact10 : ¬(FirstCountableTopology (sp10)) :=
  propLogic86 _ _ _ Shared02.fact168 Shared02.fact163 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact11 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := by
  have h36 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp10)) → (FirstCountableTopology (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp10))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp10))
  have h33 : ¬(TopologyByExample.CountablyTightSpace (sp10)) := propLogic38 (TopologyByExample.CountablyTightSpace (sp10)) (FirstCountableTopology (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) fact9 fact10 h36
  exact h33
private theorem fact12 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic146 _ _ _ _ _ _ _ Shared00.fact124 fact11 Shared00.fact117 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact13 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact14 : ¬(SequentialSpace (sp10)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
private theorem fact15 : ¬(SequentialSpace (sp4)) :=
  have _h40 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h41 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact14 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact16 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h44 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h45 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact11 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact17 : SeqCompactSpace (sp10) :=
  propLogic88 _ _ Shared02.fact159 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact18 : SeqCompactSpace (sp4) :=
  propLogic145 _ _ _ Shared00.fact108 fact17 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact19 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h52 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h53 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared00.fact117 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact20 : T2Space (sp10) :=
  propLogic85 _ _ _ Shared02.fact154 Shared02.fact170 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact21 : T2Space (sp4) :=
  propLogic145 _ _ _ Shared00.fact91 fact20 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact22 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic37 _ _ _ fact21 fact18 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact23 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h62 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ Shared00.fact123 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact24 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp10)) :=
  propLogic70 _ _ Shared02.fact164 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
private theorem fact25 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h67 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h68 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact24 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact26 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic70 _ _ Shared02.fact165 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact27 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic184 _ _ _ _ _ _ _ _ _ Shared00.fact90 Shared00.fact124 Shared00.fact114 fact26 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact28 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h75 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h76 : Nonempty (sp10) := inferInstance
  propLogic148 _ _ _ Shared00.fact120 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact29 : TopologyByExample.ScatteredSpace (sp10) :=
  propLogic139 _ _ Shared02.fact166 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OmegaOne)))
private theorem fact30 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic145 _ _ _ Shared00.fact97 fact29 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact31 : ZeroDimensionalSpace (sp10) :=
  propLogic92 _ _ _ Shared02.fact171 Shared02.fact170 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact32 : ZeroDimensionalSpace (sp4) :=
  propLogic145 _ _ _ Shared00.fact98 fact31 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact33 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h87 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ Shared00.fact116 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact34 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h90 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h91 : Nonempty (sp10) := inferInstance
  propLogic148 _ _ _ Shared00.fact118 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact35 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h94 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h95 : Nonempty (sp10) := inferInstance
  propLogic165 _ _ _ _ _ Shared00.fact90 Shared00.fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact36 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h98 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h99 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ Shared00.fact113 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact37 : ¬(FrechetUrysohnSpace (sp10)) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp10)))
private theorem fact38 : ¬(TopologyByExample.CorsonCompactSpace (sp10)) :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (sp10)))
private theorem fact39 : ¬(TopologyByExample.EberleinCompactSpace (sp10)) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (sp10)))
private theorem fact40 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h108 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h109 : Nonempty (sp10) := inferInstance
  propLogic87 _ _ _ fact39 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact41 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h112 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h113 : Nonempty (sp10) := inferInstance
  propLogic87 _ _ _ fact38 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact42 : ¬(PreconnectedSpace (sp4)) :=
  have _h116 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h117 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ Shared00.fact102 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact43 : CompactSpace (sp10) :=
  propLogic84 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact44 : CompactSpace (sp4) :=
  propLogic145 _ _ _ Shared00.fact90 fact43 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact45 : ¬(SecondCountableTopology (sp10)) :=
  propLogic70 _ _ Shared02.fact167 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact46 : ¬(Finite (sp10)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp10)))
private theorem fact47 : ¬(Finite (sp1)) :=
  propLogic82 _ _ _ fact46 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact48 : ¬(TopologicalSpace.SeparableSpace (sp10)) :=
  propLogic142 _ _ Shared02.fact161 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact49 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic82 _ _ _ fact48 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact50 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact49 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact51 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h137 : Nonempty (ℕ → Bool) := inferInstance
  have _h138 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ Shared00.fact93 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact52 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ fact51 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact53 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h143 : Nonempty (ℕ → Bool) := inferInstance
  have _h144 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic87 _ _ _ Shared00.fact92 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact54 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic87 _ _ _ fact53 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact55 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (sp10)))
private theorem fact56 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic82 _ _ _ fact55 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact57 : ¬(∀ S : Set (Set (sp10)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic142 _ _ Shared02.fact151 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
private theorem fact58 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ fact57 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact59 : ¬(FirstCountableTopology (sp1)) :=
  propLogic82 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact60 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic82 _ _ _ fact37 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact61 : ¬(SequentialSpace (sp1)) :=
  propLogic82 _ _ _ fact14 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact62 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic82 _ _ _ fact11 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.RadialSpace (sp10) := by
  first
  | infer_instance
  |
    have h165 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (TopologyByExample.RadialSpace (sp10)) := by
      clear * - 
      let X : Type _ := sp10
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (sp10))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (sp10))
    have h164 : TopologyByExample.RadialSpace (sp10) := propLogic3 (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (TopologyByExample.RadialSpace (sp10)) fact9 h165
    exact h164
private theorem fact64 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared01.fact156 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
private theorem fact65 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact64 Shared00.fact89 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact66 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact67 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact68 : TopologyByExample.RadialSpace (sp1) :=
  propLogic83 _ _ _ fact63 fact67 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact69 : SeqCompactSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact70 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact69 Shared00.fact108 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact71 : SeqCompactSpace (sp1) :=
  propLogic83 _ _ _ fact17 fact70 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact72 : TopologyByExample.HasNontrivialConvergentSequence (sp10) :=
  propLogic6 _ _ Shared02.fact160 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
private theorem fact73 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic89 _ _ _ fact72 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact74 : Cardinal.mk (sp10) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
private theorem fact75 : ¬(TopologyByExample.ContainsBetaNat (sp10)) :=
  propLogic17 _ _ fact74 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (sp10)))
private theorem fact76 : T2Space (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact168 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact77 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact76 Shared00.fact91 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact78 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic37 _ _ _ fact77 fact70 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact79 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic90 _ _ _ fact75 fact78 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact80 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic82 _ _ _ fact26 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact81 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic82 _ _ _ fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact82 : T1Space (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact169 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact83 : FirstCountableTopology (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact164 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact84 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic115 _ _ Shared01.fact152 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact85 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic116 _ _ _ _ _ _ _ _ _ Shared00.fact123 fact82 fact83 fact84 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact86 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic87 _ _ _ fact85 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact87 : ¬(TopologyByExample.HereditarilySeparableSpace (sp10)) :=
  propLogic142 _ _ Shared02.fact162 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact88 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic82 _ _ _ fact87 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact89 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic115 _ _ Shared01.fact152 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact90 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h217 : Nonempty (ℕ → Bool) := inferInstance
  have _h218 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic82 _ _ _ fact89 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic87 _ _ _ fact90 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact92 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact150 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact93 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact92 Shared00.fact98 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : ZeroDimensionalSpace (sp1) :=
  propLogic83 _ _ _ fact31 fact93 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact95 : ¬(ExtremallyDisconnected (sp10)) :=
  propLogic70 _ _ Shared02.fact158 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.OmegaOne)))
private theorem fact96 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic82 _ _ _ fact95 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact97 : CompletelyRegularSpace (sp10) :=
  propLogic151 _ _ _ _ Shared02.fact154 Shared02.fact170 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact98 : ¬(TopologyByExample.FSpace (sp10)) :=
  propLogic29 _ _ _ _ fact97 fact20 fact72 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (sp10)))
private theorem fact99 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic82 _ _ _ fact98 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact100 : CompactSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact148 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact101 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic145 _ _ _ fact100 Shared00.fact90 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact102 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h243 : Nonempty (ℕ → Bool) := inferInstance
  have _h244 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  propLogic154 _ _ _ _ _ Shared00.fact90 Shared00.fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact43 fact101 fact102 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact104 : ¬(TopologyByExample.DyadicSpace (sp10)) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp10)))
private theorem fact105 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic82 _ _ _ fact104 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact106 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic82 _ _ _ fact39 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact107 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic82 _ _ _ fact38 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact108 : ¬(PreconnectedSpace (sp1)) :=
  have _h256 : Nonempty (sp10) := inferInstance
  have h258 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h258
  have h259 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h259
  have _h257 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact109 : CompactSpace (sp1) :=
  propLogic83 _ _ _ fact43 fact101 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact110 : T2Space (sp1) :=
  propLogic83 _ _ _ fact20 fact77 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact111 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact112 : ¬(Finite (ℕ → Bool)) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact113 : ¬(Finite (sp2)) :=
  propLogic109 _ _ _ fact112 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact114 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact106 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact115 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic111 _ _ _ fact114 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact116 : ¬(Countable (sp2)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp2)))
private theorem fact117 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic82 _ _ _ Shared00.fact93 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact118 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic111 _ _ _ fact117 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact119 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic82 _ _ _ Shared00.fact92 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact120 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic111 _ _ _ fact119 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact122 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact122 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic111 _ _ _ fact121 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact123 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared00.fact109 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact124 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic111 _ _ _ fact123 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact125 : ¬(FirstCountableTopology (sp5)) :=
  propLogic82 _ _ _ Shared00.fact119 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact126 : ¬(FirstCountableTopology (sp2)) :=
  propLogic111 _ _ _ fact125 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact127 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic87 _ _ _ fact37 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact128 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic111 _ _ _ fact127 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact129 : ¬(SequentialSpace (sp5)) :=
  propLogic87 _ _ _ fact14 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact130 : ¬(SequentialSpace (sp2)) :=
  propLogic111 _ _ _ fact129 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact131 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic87 _ _ _ fact11 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact132 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic111 _ _ _ fact131 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact133 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h309 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h308 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic3 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact133 h309
    exact h308
private theorem fact135 : TopologyByExample.RadialSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact105 fact63 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact136 : TopologyByExample.RadialSpace (sp2) :=
  propLogic188 _ _ _ fact134 fact135 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact137 : SeqCompactSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact108 fact17 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact138 : SeqCompactSpace (sp2) :=
  propLogic188 _ _ _ fact69 fact137 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact139 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic28 _ _ _ fact69 fact112 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact140 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic114 _ _ _ fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h324 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h323 : CompletelyNormalSpace (ℕ → Bool) := propLogic6 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact133 h324
    exact h323
private theorem fact142 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic17 _ _ fact141 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact143 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic90 _ _ _ Shared00.fact103 fact75 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact144 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic189 _ _ _ fact142 fact143 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact145 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact123 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact146 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic111 _ _ _ fact145 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact147 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic87 _ _ _ fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact148 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic111 _ _ _ fact147 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact149 : CompletelyNormalSpace (sp10) :=
  propLogic91 _ _ _ _ Shared02.fact150 Shared02.fact154 Shared02.fact170 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact150 : CompletelyNormalSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact95 fact149 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact151 : CompletelyNormalSpace (sp2) :=
  propLogic188 _ _ _ fact141 fact150 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact152 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact120 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact153 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic111 _ _ _ fact152 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact154 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic109 _ _ _ fact89 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact155 : ZeroDimensionalSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact98 fact31 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact156 : ZeroDimensionalSpace (sp2) :=
  propLogic188 _ _ _ fact92 fact155 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact157 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic27 _ _ _ fact69 fact112 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact158 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic23 _ _ _ fact76 fact157 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact159 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic109 _ _ _ fact158 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact160 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic105 _ _ Shared01.fact151 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact161 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic29 _ _ _ _ fact160 fact76 fact139 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact162 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic109 _ _ _ fact161 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact163 : CompactSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact90 fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact164 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic93 _ _ _ _ _ Shared00.fact90 fact43 Shared00.fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact165 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic73 _ _ _ _ _ fact100 fact163 fact164 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact166 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact113 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact167 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic111 _ _ _ fact166 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact168 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic87 _ _ _ fact39 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact169 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic111 _ _ _ fact168 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact170 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic87 _ _ _ fact38 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact171 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic111 _ _ _ fact170 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact172 : ¬(PreconnectedSpace (sp2)) :=
  have _h384 : Nonempty (ℕ → Bool) := inferInstance
  have h386 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h386
  have _h385 : Nonempty (sp5) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact173 : CompactSpace (sp2) :=
  propLogic188 _ _ _ fact100 fact163 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact174 : T2Space (sp5) :=
  propLogic83 _ _ _ Shared00.fact91 fact20 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact175 : T2Space (sp2) :=
  propLogic188 _ _ _ fact76 fact174 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact176 : ¬(Finite (sp5)) :=
  propLogic82 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact177 : ¬(Countable (sp5)) :=
  propLogic5 _ _ fact114 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp5)))
private theorem fact178 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic89 _ _ _ Shared00.fact117 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact179 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic83 _ _ _ Shared00.fact97 fact29 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact180 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic82 _ _ _ Shared00.fact116 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact181 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic82 _ _ _ Shared00.fact118 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact182 : ¬(PreconnectedSpace (sp5)) :=
  have _h407 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h408 : Nonempty (sp10) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact183 : ¬(Finite (sp0)) :=
  propLogic64 _ _ _ Shared00.fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact184 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic62 _ _ _ Shared02.fact139 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact185 : ¬(Countable (sp0)) :=
  propLogic5 _ _ fact184 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact186 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic64 _ _ _ Shared00.fact33 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact187 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic62 _ _ _ Shared02.fact121 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact49 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact189 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic66 _ _ _ Shared00.fact38 Shared02.fact123 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact190 : ¬(FirstCountableTopology (sp0)) :=
  propLogic64 _ _ _ Shared00.fact52 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact191 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact39 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact192 : ¬(SequentialSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact59 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact193 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact41 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact194 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact57 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact195 : ¬(SeqCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact56 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact196 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic69 _ _ _ Shared00.fact46 Shared02.fact134 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact197 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact198 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact48 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact199 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact53 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact200 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact35 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact201 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact54 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact202 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact58 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact203 : ZeroDimensionalSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact60 Shared02.fact147 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact204 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic64 _ _ _ Shared00.fact51 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact205 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact44 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact206 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared00.fact34 Shared02.fact119 Shared00.fact55 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact207 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact47 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact208 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact50 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact209 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic64 _ _ _ Shared00.fact40 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact210 : ¬(PreconnectedSpace (sp0)) :=
  have _h465 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h466 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact211 : CompactSpace (sp0) :=
  propLogic66 _ _ _ Shared00.fact34 Shared02.fact119 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact212 : T2Space (sp0) :=
  propLogic66 _ _ _ Shared00.fact36 Shared02.fact120 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact213 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic5 _ _ Shared02.fact139 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact214 : ¬(SecondCountableTopology (sp6)) :=
  propLogic108 _ _ fact213 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact215 : ¬(Finite (sp6)) :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact216 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact139 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact217 : ¬(Countable (sp6)) :=
  propLogic5 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact218 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic107 _ _ Shared02.fact122 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact219 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic107 _ _ Shared02.fact121 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact220 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic108 _ _ Shared02.fact137 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact221 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic105 _ _ Shared02.fact123 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact222 : ¬(FirstCountableTopology (sp6)) :=
  propLogic107 _ _ Shared02.fact136 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact223 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic108 _ _ Shared02.fact130 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact224 : ¬(SequentialSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact143 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact225 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic152 _ _ _ _ Shared02.fact119 Shared02.fact120 Shared02.fact132 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact226 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic108 _ _ Shared02.fact132 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact227 : ¬(SeqCompactSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact142 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h503 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic84 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact229 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic105 _ _ Shared02.fact124 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact230 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact141 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact231 : T2Space (sp6) :=
  propLogic3 _ _ Shared02.fact120 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact232 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic108 _ _ Shared02.fact125 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact233 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic1 _ _ _ fact231 fact232 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp6)))
private theorem fact234 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact140 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact235 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h518 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h521 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact237 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h525 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic72 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact238 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp6)))
private theorem fact239 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic108 _ _ Shared02.fact128 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact240 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic108 _ _ Shared02.fact135 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact241 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact138 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact242 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic107 _ _ Shared02.fact131 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact243 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic84 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact244 : PreconnectedSpace (sp6) :=
  propLogic6 _ _ fact243 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact245 : CompactSpace (sp6) :=
  have _h541 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic3 _ _ Shared02.fact119 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact246 : ¬(SecondCountableTopology (sp8)) :=
  have _h545 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact45 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact247 : ¬(Finite (sp8)) :=
  propLogic5 _ _ fact246 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp8)))
private theorem fact248 : ¬(Countable (sp8)) :=
  have _h549 : Nonempty (ℕ → Bool) := inferInstance
  have _h550 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ fact111 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact249 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact250 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic6 _ _ fact249 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact251 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic145 _ _ _ fact250 fact74 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)) (h1 := h1) (h2 := h2))
private theorem fact252 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic3 _ _ Shared01.fact171 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact253 : TopologyByExample.WeightAtMostContinuum (sp10) :=
  propLogic20 _ _ _ _ fact43 fact20 fact74 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (sp10)) (h3 := h3))
private theorem fact254 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic145 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact255 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h563 : Nonempty (ℕ → Bool) := inferInstance
  have _h564 : Nonempty (sp10) := inferInstance
  propLogic87 _ _ _ fact55 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact256 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h567 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact48 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact257 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h570 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact57 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact258 : ¬(FirstCountableTopology (sp8)) :=
  have _h573 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact10 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact259 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic146 _ _ _ _ _ _ _ fact82 fact11 fact139 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact260 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic5 _ _ fact259 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact261 : ¬(SequentialSpace (sp8)) :=
  have _h580 : Nonempty (ℕ → Bool) := inferInstance
  have _h581 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact14 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact262 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  have _h584 : Nonempty (ℕ → Bool) := inferInstance
  have _h585 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact11 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact263 : SeqCompactSpace (sp8) :=
  propLogic145 _ _ _ fact69 fact17 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact264 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h590 : Nonempty (ℕ → Bool) := inferInstance
  have _h591 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ fact139 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact265 : T2Space (sp8) :=
  propLogic145 _ _ _ fact76 fact20 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact266 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic37 _ _ _ fact265 fact263 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact267 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h598 : Nonempty (ℕ → Bool) := inferInstance
  propLogic70 _ _ fact26 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact268 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h601 : Nonempty (ℕ → Bool) := inferInstance
  have _h602 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact24 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact269 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic116 _ _ _ _ _ _ _ _ _ fact26 fact82 fact83 fact84 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact270 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h607 : Nonempty (ℕ → Bool) := inferInstance
  have _h608 : Nonempty (sp10) := inferInstance
  propLogic147 _ _ _ fact87 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact271 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h611 : Nonempty (ℕ → Bool) := inferInstance
  have _h612 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ fact89 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact272 : ZeroDimensionalSpace (sp8) :=
  propLogic145 _ _ _ fact92 fact31 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact273 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h617 : Nonempty (sp10) := inferInstance
  propLogic70 _ _ fact158 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact274 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h620 : Nonempty (ℕ → Bool) := inferInstance
  have _h621 : Nonempty (sp10) := inferInstance
  propLogic148 _ _ _ fact161 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h624 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (CompletelyNormalSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp8))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp8))
  have h623 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic4 (CompletelyNormalSpace (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) fact269 h624
  exact h623
private theorem fact276 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h626 : Nonempty (ℕ → Bool) := inferInstance
  have _h627 : Nonempty (sp10) := inferInstance
  propLogic87 _ _ _ fact104 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact277 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  have _h630 : Nonempty (ℕ → Bool) := inferInstance
  have _h631 : Nonempty (sp10) := inferInstance
  propLogic87 _ _ _ fact39 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact278 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  have _h634 : Nonempty (ℕ → Bool) := inferInstance
  have _h635 : Nonempty (sp10) := inferInstance
  propLogic87 _ _ _ fact38 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact279 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic107 _ _ Shared01.fact153 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact280 : ¬(PreconnectedSpace (sp8)) :=
  have _h640 : Nonempty (ℕ → Bool) := inferInstance
  have _h641 : Nonempty (sp10) := inferInstance
  propLogic82 _ _ _ fact279 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact281 : CompactSpace (sp8) :=
  propLogic145 _ _ _ fact100 fact43 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact282 : ¬(Finite (sp3)) :=
  propLogic82 _ _ _ fact46 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact283 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic82 _ _ _ fact48 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact284 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact283 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact285 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic145 _ _ _ fact250 Shared02.fact85 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
private theorem fact286 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic83 _ _ _ fact74 fact285 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact287 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact252 Shared02.fact118 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact288 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic83 _ _ _ fact253 fact287 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact289 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic82 _ _ _ fact55 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact290 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ fact57 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact291 : ¬(FirstCountableTopology (sp3)) :=
  propLogic82 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact292 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic82 _ _ _ fact37 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact293 : ¬(SequentialSpace (sp3)) :=
  propLogic82 _ _ _ fact14 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact294 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic82 _ _ _ fact11 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact295 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact64 Shared02.fact94 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact296 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact295 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact297 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact296 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact298 : TopologyByExample.RadialSpace (sp3) :=
  propLogic83 _ _ _ fact63 fact297 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact299 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact69 Shared02.fact91 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact300 : SeqCompactSpace (sp3) :=
  propLogic83 _ _ _ fact17 fact299 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact301 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic89 _ _ _ fact72 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact302 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact76 Shared02.fact90 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact303 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic37 _ _ _ fact302 fact299 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact304 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic90 _ _ _ fact75 fact303 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact305 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic82 _ _ _ fact26 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact306 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic82 _ _ _ fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact307 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic116 _ _ _ _ _ _ _ _ _ Shared02.fact113 fact82 fact83 fact84 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact308 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic87 _ _ _ fact307 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact309 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic82 _ _ _ fact87 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact310 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h703 : Nonempty (ℕ → Bool) := inferInstance
  have _h704 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic82 _ _ _ fact89 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact311 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic87 _ _ _ fact310 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact312 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact92 Shared02.fact88 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact313 : ZeroDimensionalSpace (sp3) :=
  propLogic83 _ _ _ fact31 fact312 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact314 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic82 _ _ _ fact95 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact315 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic82 _ _ _ fact98 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact316 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic145 _ _ _ fact100 Shared02.fact86 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact317 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h719 : Nonempty (ℕ → Bool) := inferInstance
  have _h720 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  propLogic154 _ _ _ _ _ Shared02.fact86 Shared02.fact112 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
private theorem fact318 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ fact43 fact316 fact317 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact319 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic82 _ _ _ fact104 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact320 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic82 _ _ _ fact39 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact321 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic82 _ _ _ fact38 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact322 : ¬(PreconnectedSpace (sp3)) :=
  have _h730 : Nonempty (sp10) := inferInstance
  have h732 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h732
  have h733 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h733
  have _h731 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact323 : CompactSpace (sp3) :=
  propLogic83 _ _ _ fact43 fact316 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact324 : T2Space (sp3) :=
  propLogic83 _ _ _ fact20 fact302 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact325 : ¬(Finite (sp9)) :=
  propLogic82 _ _ _ fact112 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact326 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic87 _ _ _ fact48 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact327 : ¬(Countable (sp9)) :=
  propLogic5 _ _ fact326 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp9)))
private theorem fact328 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic83 _ _ _ fact250 fact74 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact329 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic83 _ _ _ fact252 fact253 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact330 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic87 _ _ _ fact55 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact331 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ fact57 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact332 : ¬(FirstCountableTopology (sp9)) :=
  propLogic87 _ _ _ fact10 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact333 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic87 _ _ _ fact37 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact334 : ¬(SequentialSpace (sp9)) :=
  propLogic87 _ _ _ fact14 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact335 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic87 _ _ _ fact11 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact336 : TopologyByExample.RadialSpace (sp9) :=
  propLogic83 _ _ _ fact134 fact63 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact337 : SeqCompactSpace (sp9) :=
  propLogic83 _ _ _ fact69 fact17 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact338 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic89 _ _ _ fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact339 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic90 _ _ _ fact142 fact75 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact340 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic87 _ _ _ fact26 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact341 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic87 _ _ _ fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact342 : CompletelyNormalSpace (sp9) :=
  propLogic83 _ _ _ fact141 fact149 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact343 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic87 _ _ _ fact87 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact344 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic82 _ _ _ fact89 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact345 : ZeroDimensionalSpace (sp9) :=
  propLogic83 _ _ _ fact92 fact31 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact346 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic82 _ _ _ fact158 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact347 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic82 _ _ _ fact161 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h786 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp10
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h785 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic134 (CompactSpace (sp10)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact100 fact43 fact133 fact9 h786
    exact h785
private theorem fact349 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic87 _ _ _ fact104 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact350 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic87 _ _ _ fact39 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact351 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic87 _ _ _ fact38 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact352 : ¬(PreconnectedSpace (sp9)) :=
  have _h794 : Nonempty (ℕ → Bool) := inferInstance
  have _h795 : Nonempty (sp10) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact353 : CompactSpace (sp9) :=
  propLogic83 _ _ _ fact100 fact43 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact354 : T2Space (sp9) :=
  propLogic83 _ _ _ fact76 fact20 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact355 : ¬(Finite (sp7)) :=
  propLogic64 _ _ _ Shared02.fact105 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact356 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact110 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact357 : ¬(Countable (sp7)) :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact358 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic66 _ _ _ Shared02.fact85 fact74 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact359 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic66 _ _ _ Shared02.fact118 fact253 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact360 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact361 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic64 _ _ _ Shared02.fact97 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact362 : ¬(FirstCountableTopology (sp7)) :=
  propLogic64 _ _ _ Shared02.fact95 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact363 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic62 _ _ _ fact37 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact364 : ¬(SequentialSpace (sp7)) :=
  propLogic62 _ _ _ fact14 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact365 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic62 _ _ _ fact11 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact366 : TopologyByExample.RadialSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact114 fact63 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact367 : SeqCompactSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact91 fact17 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact368 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic94 _ _ _ Shared02.fact108 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact369 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic69 _ _ _ Shared02.fact92 fact75 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact370 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact113 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact371 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic62 _ _ _ fact24 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact372 : CompletelyNormalSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact87 fact149 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact373 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact111 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact374 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact115 fact29 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact375 : ZeroDimensionalSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact88 fact31 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact376 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic64 _ _ _ Shared02.fact107 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact377 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact109 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact378 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic119 _ _ _ _ _ Shared02.fact86 fact43 Shared02.fact112 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact379 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic64 _ _ _ Shared02.fact104 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact380 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic62 _ _ _ fact39 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact381 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic62 _ _ _ fact38 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact382 : ¬(PreconnectedSpace (sp7)) :=
  have _h856 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h857 : Nonempty (sp10) := inferInstance
  propLogic72 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact383 : CompactSpace (sp7) :=
  propLogic66 _ _ _ Shared02.fact86 fact43 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact384 : T2Space (sp7) :=
  propLogic66 _ _ _ Shared02.fact90 fact20 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact385 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic5 _ _ Shared02.fact161 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
private theorem fact386 : ¬(Countable (sp10)) :=
  propLogic142 _ _ fact385 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact387 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic5 _ _ Shared02.fact165 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact388 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact387 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
private theorem fact389 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ _ Shared02.fact169 fact388 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact390 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic70 _ _ fact389 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(PreconnectedSpace (sp10)) := by
  have h876 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (PreconnectedSpace (sp10)) → (LocallyConnectedSpace (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : PreconnectedSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp10))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp10))
  have h867 : ¬(PreconnectedSpace (sp10)) := propLogic45 (PreconnectedSpace (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (LocallyConnectedSpace (sp10)) fact9 fact390 h876
  exact h867
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact13, fact15, fact16, fact12, fact18, fact19, fact22, fact23, fact25, fact27, fact28, fact30, fact32, fact33, fact34, fact35, fact36, fact40, fact41, fact42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact12) (dec_true fact18) (dec_true fact19) (dec_false fact22) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_true fact30) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact40) (dec_false fact41) (dec_false fact42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact44, fact21⟩, realises13⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact47, fact50, fact52, fact54, fact56, fact49, fact58, fact59, fact60, fact61, fact62, fact68, fact71, fact73, fact79, fact80, fact81, fact86, fact88, fact91, fact94, fact96, fact99, fact103, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact47) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_false fact49) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact68) (dec_true fact71) (dec_true fact73) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact86) (dec_false fact88) (dec_false fact91) (dec_true fact94) (dec_false fact96) (dec_false fact99) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact109, fact110⟩, realises16⟩
-- 0000000000011100010010000000: sum(cantor-set, sum(fort-two-to-c, omega-one-plus-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(Finite ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) := ⟨fact113, fact116, fact118, fact120, fact122, fact115, fact124, fact126, fact128, fact130, fact132, fact136, fact138, fact140, fact144, fact146, fact148, fact151, fact153, fact154, fact156, fact159, fact162, fact165, fact167, fact169, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  Core.mk_realises 1193984 (dec_false fact113) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact115) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_true fact136) (dec_true fact138) (dec_true fact140) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_true fact151) (dec_false fact153) (dec_false fact154) (dec_true fact156) (dec_false fact159) (dec_false fact162) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), inferInstance, ⟨fact173, fact175⟩, realises22⟩
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness24 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact176, fact177, fact117, fact119, fact121, fact114, fact123, fact125, fact127, fact129, fact131, fact135, fact137, fact178, fact143, fact145, fact147, fact150, fact152, fact179, fact155, fact180, fact181, fact164, fact166, fact168, fact170, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises24 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact176) (dec_false fact177) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact114) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_true fact135) (dec_true fact137) (dec_true fact178) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_true fact150) (dec_false fact152) (dec_true fact179) (dec_true fact155) (dec_false fact180) (dec_false fact181) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact170) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow24 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact163, fact174⟩, realises24⟩
-- 0000001000000010000010000000: sum(beta-nat-identified-pair, measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) := ⟨fact183, fact185, fact186, fact187, fact188, fact184, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  Core.mk_realises 1065024 (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact184) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact211, fact212⟩, realises50⟩
-- 0000001000000110000000000001: uniform-cone(measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) := ⟨fact215, fact217, fact218, fact219, fact220, fact216, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact233, fact232, fact234, fact235, fact236, fact238, fact237, fact239, fact240, fact241, fact242, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  Core.mk_realises 134242368 (dec_false fact215) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact216) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact233) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_false fact237) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact245, fact231⟩, realises53⟩
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact247, fact248, fact251, fact254, fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact259, fact263, fact264, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact247) (dec_false fact248) (dec_true fact251) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact259) (dec_true fact263) (dec_true fact264) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact281, fact265⟩, realises94⟩
-- 0011000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact282, fact284, fact286, fact288, fact289, fact283, fact290, fact291, fact292, fact293, fact294, fact298, fact300, fact301, fact304, fact305, fact306, fact308, fact309, fact311, fact313, fact314, fact315, fact318, fact319, fact320, fact321, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  Core.mk_realises 1062924 (dec_false fact282) (dec_false fact284) (dec_true fact286) (dec_true fact288) (dec_false fact289) (dec_false fact283) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact298) (dec_true fact300) (dec_true fact301) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact311) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact323, fact324⟩, realises98⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact325, fact327, fact328, fact329, fact330, fact326, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact325) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_false fact330) (dec_false fact326) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact353, fact354⟩, realises105⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact355, fact357, fact358, fact359, fact360, fact356, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false fact355) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_false fact360) (dec_false fact356) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact383, fact384⟩, realises106⟩
-- 0011000000011100010110010000: omega-one-plus-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(Finite (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Countable (OnePoint TopologyByExample.OmegaOne))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.OmegaOne))) := ⟨fact46, fact386, fact74, fact253, fact55, fact48, fact57, fact10, fact37, fact14, fact11, fact63, fact17, fact72, fact75, fact26, fact24, fact149, fact87, fact29, fact31, fact95, fact98, fact9, fact104, fact39, fact38, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow (OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  Core.mk_realises 10106892 (dec_false fact46) (dec_false fact386) (dec_true fact74) (dec_true fact253) (dec_false fact55) (dec_false fact48) (dec_false fact57) (dec_false fact10) (dec_false fact37) (dec_false fact14) (dec_false fact11) (dec_true fact63) (dec_true fact17) (dec_true fact72) (dec_false fact75) (dec_false fact26) (dec_false fact24) (dec_true fact149) (dec_false fact87) (dec_true fact29) (dec_true fact31) (dec_false fact95) (dec_false fact98) (dec_true fact9) (dec_false fact104) (dec_false fact39) (dec_false fact38) (dec_false fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, ⟨fact43, fact20⟩, realises107⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
