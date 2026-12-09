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
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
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
private theorem fact0 : ¬(Finite (sp8)) :=
  have _h2 : Nonempty (ℕ → Bool) := inferInstance
  have _h3 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact1 : ¬(Countable (sp8)) :=
  have _h6 : Nonempty (ℕ → Bool) := inferInstance
  have _h7 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact2 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic57 _ _ _ Shared02.fact76 Shared03.fact148 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)) (h1 := h1) (h2 := h2))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic57 _ _ _ Shared02.fact131 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact4 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h14 : Nonempty (ℕ → Bool) := inferInstance
  have _h15 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared03.fact191 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact5 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h18 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ Shared03.fact195 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact6 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h21 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ Shared03.fact164 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact7 : ¬(FirstCountableTopology (sp8)) :=
  have _h24 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ Shared03.fact171 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact8 : ¬(TopologyByExample.RadialSpace (sp8)) :=
  propLogic160 _ _ _ _ _ _ _ Shared03.fact220 Shared03.fact172 Shared02.fact114 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact9 : ¬(FrechetUrysohnSpace (sp8)) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp8)))
private theorem fact10 : ¬(SequentialSpace (sp8)) :=
  have _h31 : Nonempty (ℕ → Bool) := inferInstance
  have _h32 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact157 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact11 : ¬(TopologyByExample.CountablyTightSpace (sp8)) :=
  have _h35 : Nonempty (ℕ → Bool) := inferInstance
  have _h36 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact172 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact12 : SeqCompactSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact231 Shared03.fact197 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  have _h41 : Nonempty (ℕ → Bool) := inferInstance
  have _h42 : Nonempty (sp10) := inferInstance
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact14 : T2Space (sp8) :=
  propLogic57 _ _ _ Shared03.fact227 Shared03.fact180 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact15 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic2 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp8)))
private theorem fact16 : ¬(PerfectlyNormalSpace (sp8)) :=
  have _h49 : Nonempty (ℕ → Bool) := inferInstance
  propLogic43 _ _ Shared03.fact190 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact17 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp8)) :=
  have _h52 : Nonempty (ℕ → Bool) := inferInstance
  have _h53 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact186 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact18 : ¬(CompletelyNormalSpace (sp8)) :=
  propLogic60 _ _ _ _ _ _ _ _ _ Shared03.fact190 Shared03.fact220 Shared03.fact223 Shared03.fact225 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact19 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  have _h58 : Nonempty (ℕ → Bool) := inferInstance
  have _h59 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact188 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact20 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  have _h62 : Nonempty (ℕ → Bool) := inferInstance
  have _h63 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact21 : ZeroDimensionalSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact266 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact22 : ¬(ExtremallyDisconnected (sp8)) :=
  have _h68 : Nonempty (sp10) := inferInstance
  propLogic43 _ _ Shared02.fact113 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact23 : ¬(TopologyByExample.FSpace (sp8)) :=
  have _h71 : Nonempty (ℕ → Bool) := inferInstance
  have _h72 : Nonempty (sp10) := inferInstance
  propLogic161 _ _ _ Shared02.fact115 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact24 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := by
  have h75 : (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) → (CompletelyNormalSpace (sp8)) := by
    clear * - 
    let X : Type _ := sp8
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp8))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp8))
  have h74 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp8)) (∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) fact18 h75
  exact h74
private theorem fact25 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  have _h77 : Nonempty (ℕ → Bool) := inferInstance
  have _h78 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared03.fact173 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact26 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  have _h81 : Nonempty (ℕ → Bool) := inferInstance
  have _h82 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared03.fact174 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact27 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  have _h85 : Nonempty (ℕ → Bool) := inferInstance
  have _h86 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared03.fact159 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact28 : ¬(PreconnectedSpace (sp8)) :=
  have _h89 : Nonempty (ℕ → Bool) := inferInstance
  have _h90 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared02.fact88 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact29 : CompactSpace (sp8) :=
  propLogic57 _ _ _ Shared03.fact211 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact30 : ¬(Finite (sp1)) :=
  propLogic67 _ _ _ Shared03.fact184 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact31 : ¬(Countable (sp1)) :=
  propLogic67 _ _ _ Shared03.fact163 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact32 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared03.fact208 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact33 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic89 _ _ _ Shared03.fact264 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact34 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact191 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact35 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact195 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact36 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared03.fact164 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact37 : ¬(FirstCountableTopology (sp1)) :=
  propLogic67 _ _ _ Shared03.fact171 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact38 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact158 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact39 : ¬(SequentialSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact40 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact41 : TopologyByExample.RadialSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact192 Shared03.fact259 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact42 : SeqCompactSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact197 Shared03.fact234 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact43 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic120 _ _ _ Shared03.fact182 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic121 _ _ _ Shared03.fact156 Shared03.fact235 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact190 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact186 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact47 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic89 _ _ _ Shared03.fact226 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact48 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact188 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact49 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  propLogic89 _ _ _ Shared03.fact261 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact50 : ZeroDimensionalSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact201 Shared03.fact270 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact51 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic67 _ _ _ Shared03.fact179 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact52 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact183 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact53 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact149 Shared03.fact212 Shared03.fact257 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact54 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact173 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact55 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact174 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact56 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact159 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact57 : ¬(PreconnectedSpace (sp1)) :=
  have _h149 : Nonempty (sp10) := inferInstance
  have h151 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h151
  have h152 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h152
  have _h150 : Nonempty ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact58 : CompactSpace (sp1) :=
  propLogic119 _ _ _ Shared03.fact149 Shared03.fact212 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact59 : T2Space (sp1) :=
  propLogic119 _ _ _ Shared03.fact180 Shared03.fact228 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
private theorem fact60 : ¬(Finite (sp3)) :=
  propLogic67 _ _ _ Shared03.fact184 («conditional_rule.sum-finite» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact61 : ¬(Countable (sp3)) :=
  propLogic67 _ _ _ Shared03.fact163 («conditional_rule.sum-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact62 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared03.fact148 Shared01.fact255 («conditional_rule.sum-cardinality-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact63 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic119 _ _ _ Shared03.fact198 Shared01.fact318 («conditional_rule.sum-weight-at-most-c» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact191 («conditional_rule.sum-metrizable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact65 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact195 («conditional_rule.sum-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact66 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared03.fact164 («conditional_rule.sum-countable-chain-condition» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact67 : ¬(FirstCountableTopology (sp3)) :=
  propLogic67 _ _ _ Shared03.fact171 («conditional_rule.sum-first-countable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact68 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact158 («conditional_rule.sum-frechet-urysohn» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact69 : ¬(SequentialSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact70 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact71 : TopologyByExample.RadialSpace (sp3) :=
  propLogic119 _ _ _ Shared03.fact192 Shared01.fact310 («conditional_rule.sum-radial» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact72 : SeqCompactSpace (sp3) :=
  propLogic119 _ _ _ Shared03.fact197 Shared01.fact282 («conditional_rule.sum-sequentially-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact73 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic120 _ _ _ Shared03.fact182 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact74 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic121 _ _ _ Shared03.fact156 Shared01.fact283 («conditional_rule.sum-contains-beta-nat» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact75 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact190 («conditional_rule.sum-perfectly-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact76 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact186 («conditional_rule.sum-hereditarily-paracompact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact77 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic89 _ _ _ Shared01.fact274 («conditional_rule.sum-completely-normal» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact78 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact188 («conditional_rule.sum-hereditarily-separable» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact79 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic89 _ _ _ Shared01.fact312 («conditional_rule.sum-scattered» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact80 : ZeroDimensionalSpace (sp3) :=
  propLogic119 _ _ _ Shared03.fact201 Shared01.fact322 («conditional_rule.sum-zero-dimensional» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact81 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic67 _ _ _ Shared03.fact179 («conditional_rule.sum-extremally-disconnected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact82 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact183 («conditional_rule.sum-f-space» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact83 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared03.fact149 Shared01.fact260 Shared01.fact308 («conditional_rule.sum-linearly-orderable-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact84 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact173 («conditional_rule.sum-dyadic» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact85 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact174 («conditional_rule.sum-eberlein-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact86 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic67 _ _ _ Shared03.fact159 («conditional_rule.sum-corson-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact87 : ¬(PreconnectedSpace (sp3)) :=
  have _h213 : Nonempty (sp10) := inferInstance
  have h215 : Nonempty (ℕ → Bool) := inferInstance
  let : Nonempty (ℕ → Bool) := h215
  have h216 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  let : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := h216
  have _h214 : Nonempty ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact88 : CompactSpace (sp3) :=
  propLogic119 _ _ _ Shared03.fact149 Shared01.fact260 («conditional_rule.sum-compact» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact89 : T2Space (sp3) :=
  propLogic119 _ _ _ Shared03.fact180 Shared01.fact277 («conditional_rule.sum-t2» (X := (sp10)) (Y := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
private theorem fact90 : ¬(Finite (sp0)) :=
  propLogic98 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact91 : ¬(Countable (sp0)) :=
  propLogic98 _ _ _ Shared03.fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact92 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared03.fact39 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact93 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic96 _ _ _ Shared01.fact224 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact57 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact95 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic96 _ _ _ Shared01.fact242 («conditional_rule.sum-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact96 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic100 _ _ _ Shared03.fact44 Shared01.fact226 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact97 : ¬(FirstCountableTopology (sp0)) :=
  propLogic98 _ _ _ Shared03.fact60 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact98 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact45 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact99 : ¬(SequentialSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact66 («conditional_rule.sum-sequential» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact100 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact49 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact101 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact64 («conditional_rule.sum-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact102 : ¬(SeqCompactSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact47 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact103 : ¬(TopologyByExample.HasNontrivialConvergentSequence (sp0)) :=
  propLogic103 _ _ _ Shared03.fact54 Shared01.fact237 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact104 : TopologyByExample.ContainsBetaNat (sp0) :=
  propLogic106 _ _ _ Shared03.fact38 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact105 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact56 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact106 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact107 : ¬(CompletelyNormalSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact108 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact62 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact109 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact65 («conditional_rule.sum-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact110 : ZeroDimensionalSpace (sp0) :=
  propLogic100 _ _ _ Shared03.fact67 Shared01.fact250 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact111 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic98 _ _ _ Shared03.fact59 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact112 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact52 («conditional_rule.sum-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact113 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact40 Shared01.fact222 Shared03.fact63 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact114 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact115 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact58 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact116 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic98 _ _ _ Shared03.fact46 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact117 : ¬(PreconnectedSpace (sp0)) :=
  have _h277 : Nonempty TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.nonempty_space
  have _h278 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact118 : CompactSpace (sp0) :=
  propLogic100 _ _ _ Shared03.fact40 Shared01.fact222 («conditional_rule.sum-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact119 : T2Space (sp0) :=
  propLogic100 _ _ _ Shared03.fact42 Shared01.fact223 («conditional_rule.sum-t2» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (Y := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact120 : ¬(Finite (sp2)) :=
  propLogic109 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact121 : ¬(Countable (sp2)) :=
  propLogic109 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact122 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ Shared03.fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact123 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic111 _ _ _ fact122 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact124 : ¬(TopologyByExample.WeightAtMostContinuum (sp5)) :=
  propLogic67 _ _ _ Shared03.fact206 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact125 : ¬(TopologyByExample.WeightAtMostContinuum (sp2)) :=
  propLogic111 _ _ _ fact124 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact127 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic111 _ _ _ fact126 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact128 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic67 _ _ _ Shared03.fact253 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact129 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic111 _ _ _ fact128 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact130 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared03.fact240 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact131 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic111 _ _ _ fact130 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact132 : ¬(FirstCountableTopology (sp5)) :=
  propLogic67 _ _ _ Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact133 : ¬(FirstCountableTopology (sp2)) :=
  propLogic111 _ _ _ fact132 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact134 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic89 _ _ _ Shared03.fact158 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact135 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic111 _ _ _ fact134 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact136 : ¬(SequentialSpace (sp5)) :=
  propLogic89 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact137 : ¬(SequentialSpace (sp2)) :=
  propLogic111 _ _ _ fact136 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact138 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic89 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact139 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic111 _ _ _ fact138 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact140 : TopologyByExample.RadialSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact252 Shared03.fact192 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact141 : TopologyByExample.RadialSpace (sp2) :=
  propLogic190 _ _ _ Shared02.fact121 fact140 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact142 : SeqCompactSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact233 Shared03.fact197 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact143 : SeqCompactSpace (sp2) :=
  propLogic190 _ _ _ Shared03.fact231 fact142 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact144 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic114 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact145 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic121 _ _ _ Shared01.fact339 Shared03.fact156 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact146 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic191 _ _ _ Shared02.fact89 fact145 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact147 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic67 _ _ _ Shared03.fact215 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact148 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic111 _ _ _ fact147 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact149 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic89 _ _ _ Shared03.fact186 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact150 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic111 _ _ _ fact149 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact151 : CompletelyNormalSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact338 Shared03.fact154 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact152 : CompletelyNormalSpace (sp2) :=
  propLogic190 _ _ _ Shared02.fact81 fact151 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact153 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic67 _ _ _ Shared03.fact254 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact154 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic111 _ _ _ fact153 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact155 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic109 _ _ _ Shared03.fact260 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact156 : ZeroDimensionalSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact269 Shared03.fact201 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact157 : ZeroDimensionalSpace (sp2) :=
  propLogic190 _ _ _ Shared03.fact266 fact156 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact158 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic109 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact159 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic109 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact160 : CompactSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact204 Shared03.fact149 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact161 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic122 _ _ _ _ _ Shared03.fact204 Shared03.fact149 Shared03.fact256 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact162 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic125 _ _ _ _ _ Shared03.fact211 fact160 fact161 («conditional_rule.sum-linearly-orderable-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact163 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact120 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact164 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic111 _ _ _ fact163 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact165 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic89 _ _ _ Shared03.fact174 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact166 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic111 _ _ _ fact165 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact167 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic89 _ _ _ Shared03.fact159 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact168 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic111 _ _ _ fact167 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact169 : ¬(PreconnectedSpace (sp2)) :=
  have _h383 : Nonempty (ℕ → Bool) := inferInstance
  have h385 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  let : Nonempty TopologyByExample.FortTwoToC.Space := h385
  have _h384 : Nonempty (sp5) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact170 : CompactSpace (sp2) :=
  propLogic190 _ _ _ Shared03.fact211 fact160 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact171 : T2Space (sp5) :=
  propLogic119 _ _ _ Shared03.fact205 Shared03.fact180 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact172 : T2Space (sp2) :=
  propLogic190 _ _ _ Shared03.fact227 fact171 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp5)))
private theorem fact173 : ¬(Finite (sp4)) :=
  have _h394 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h395 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared00.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact174 : ¬(Countable (sp4)) :=
  have _h398 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h399 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact175 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  have _h402 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h403 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared03.fact207 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact176 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  have _h406 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h407 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared03.fact206 («conditional_rule.product-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact177 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h410 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h411 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared00.fact129 («conditional_rule.product-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact178 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h414 : Nonempty (sp10) := inferInstance
  propLogic43 _ _ Shared03.fact253 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact179 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h417 : Nonempty (sp10) := inferInstance
  propLogic43 _ _ Shared03.fact240 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact180 : ¬(FirstCountableTopology (sp4)) :=
  have _h420 : Nonempty (sp10) := inferInstance
  propLogic43 _ _ Shared03.fact214 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact181 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic160 _ _ _ _ _ _ _ Shared00.fact131 Shared03.fact172 Shared00.fact124 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact182 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact183 : ¬(SequentialSpace (sp4)) :=
  have _h427 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h428 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact157 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact184 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  have _h431 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h432 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact172 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact185 : SeqCompactSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact233 Shared03.fact197 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact186 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h437 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h438 : Nonempty (sp10) := inferInstance
  propLogic120 _ _ _ Shared00.fact124 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact187 : T2Space (sp4) :=
  propLogic57 _ _ _ Shared03.fact205 Shared03.fact180 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact188 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic2 _ _ _ fact187 fact185 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact189 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h445 : Nonempty (sp10) := inferInstance
  propLogic43 _ _ Shared03.fact215 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact190 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h448 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h449 : Nonempty (sp10) := inferInstance
  propLogic64 _ _ _ Shared03.fact186 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact191 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic186 _ _ _ _ _ _ _ _ _ Shared03.fact204 Shared00.fact131 Shared00.fact121 Shared03.fact190 («conditional_rule.product-completely-normal-compact-t1-infinite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact192 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h454 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h455 : Nonempty (sp10) := inferInstance
  propLogic161 _ _ _ Shared03.fact254 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact193 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact232 Shared03.fact194 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact194 : ZeroDimensionalSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact269 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact195 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h462 : Nonempty (sp10) := inferInstance
  propLogic43 _ _ Shared00.fact123 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact196 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h465 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h466 : Nonempty (sp10) := inferInstance
  propLogic161 _ _ _ Shared00.fact125 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact197 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h469 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h470 : Nonempty (sp10) := inferInstance
  propLogic167 _ _ _ _ _ Shared03.fact204 Shared03.fact256 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact198 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h473 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h474 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared00.fact120 («conditional_rule.product-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact199 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h477 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h478 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared03.fact174 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact200 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h481 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h482 : Nonempty (sp10) := inferInstance
  propLogic89 _ _ _ Shared03.fact159 («conditional_rule.product-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact201 : ¬(PreconnectedSpace (sp4)) :=
  have _h485 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h486 : Nonempty (sp10) := inferInstance
  propLogic67 _ _ _ Shared00.fact109 («conditional_rule.product-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact202 : CompactSpace (sp4) :=
  propLogic57 _ _ _ Shared03.fact204 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact203 : ¬(Finite (sp5)) :=
  propLogic67 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact204 : ¬(Countable (sp5)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact205 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic120 _ _ _ Shared00.fact124 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact206 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic119 _ _ _ Shared03.fact232 Shared03.fact194 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact207 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic67 _ _ _ Shared00.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact208 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact125 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact209 : ¬(PreconnectedSpace (sp5)) :=
  have _h503 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h504 : Nonempty (sp10) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (sp10)))
private theorem fact210 : ¬(Finite (sp7)) :=
  propLogic98 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact211 : ¬(Countable (sp7)) :=
  propLogic98 _ _ _ Shared03.fact123 («conditional_rule.sum-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact212 : Cardinal.mk (sp7) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact112 Shared03.fact148 («conditional_rule.sum-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact213 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic100 _ _ _ Shared03.fact147 Shared03.fact198 («conditional_rule.sum-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact214 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic98 _ _ _ Shared03.fact125 («conditional_rule.sum-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact215 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic98 _ _ _ Shared03.fact139 («conditional_rule.sum-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact216 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared03.fact126 («conditional_rule.sum-countable-chain-condition» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact217 : ¬(FirstCountableTopology (sp7)) :=
  propLogic98 _ _ _ Shared03.fact124 («conditional_rule.sum-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact218 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact158 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact219 : ¬(SequentialSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact220 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact221 : TopologyByExample.RadialSpace (sp7) :=
  propLogic100 _ _ _ Shared03.fact143 Shared03.fact192 («conditional_rule.sum-radial» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact222 : SeqCompactSpace (sp7) :=
  propLogic100 _ _ _ Shared03.fact119 Shared03.fact197 («conditional_rule.sum-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact223 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic106 _ _ _ Shared03.fact137 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact224 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic103 _ _ _ Shared03.fact120 Shared03.fact156 («conditional_rule.sum-contains-beta-nat» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact225 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic98 _ _ _ Shared03.fact142 («conditional_rule.sum-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact226 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact186 («conditional_rule.sum-hereditarily-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact227 : CompletelyNormalSpace (sp7) :=
  propLogic100 _ _ _ Shared03.fact115 Shared03.fact154 («conditional_rule.sum-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact228 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic98 _ _ _ Shared03.fact140 («conditional_rule.sum-hereditarily-separable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact229 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic100 _ _ _ Shared03.fact144 Shared03.fact194 («conditional_rule.sum-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact230 : ZeroDimensionalSpace (sp7) :=
  propLogic100 _ _ _ Shared03.fact116 Shared03.fact201 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact231 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic98 _ _ _ Shared03.fact136 («conditional_rule.sum-extremally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact232 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic98 _ _ _ Shared03.fact138 («conditional_rule.sum-f-space» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact233 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact114 Shared03.fact149 Shared03.fact141 («conditional_rule.sum-linearly-orderable-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact234 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic98 _ _ _ Shared03.fact133 («conditional_rule.sum-dyadic» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact235 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact174 («conditional_rule.sum-eberlein-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact236 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact159 («conditional_rule.sum-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact237 : ¬(PreconnectedSpace (sp7)) :=
  have _h561 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  have _h562 : Nonempty (sp10) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact238 : CompactSpace (sp7) :=
  propLogic100 _ _ _ Shared03.fact114 Shared03.fact149 («conditional_rule.sum-compact» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact239 : T2Space (sp7) :=
  propLogic100 _ _ _ Shared03.fact118 Shared03.fact180 («conditional_rule.sum-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (sp10)))
private theorem fact240 : ¬(Finite (sp9)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact241 : ¬(Countable (sp9)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact242 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact76 Shared03.fact148 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact243 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic119 _ _ _ Shared02.fact131 Shared03.fact198 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact244 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact191 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact245 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact195 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact246 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared03.fact164 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact247 : ¬(FirstCountableTopology (sp9)) :=
  propLogic89 _ _ _ Shared03.fact171 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact248 : ¬(FrechetUrysohnSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact158 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact249 : ¬(SequentialSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact157 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact250 : ¬(TopologyByExample.CountablyTightSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact172 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact251 : TopologyByExample.RadialSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact121 Shared03.fact192 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact252 : SeqCompactSpace (sp9) :=
  propLogic119 _ _ _ Shared03.fact231 Shared03.fact197 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact253 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact254 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic121 _ _ _ Shared02.fact89 Shared03.fact156 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact255 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact190 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact256 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact186 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact257 : CompletelyNormalSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact81 Shared03.fact154 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact258 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact188 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact259 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact260 : ZeroDimensionalSpace (sp9) :=
  propLogic119 _ _ _ Shared03.fact266 Shared03.fact201 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact261 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact262 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h615 : (((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := sp10
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace (sp10)) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder)))
    have h614 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic154 (CompactSpace (sp10)) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact211 Shared03.fact149 Shared02.fact80 Shared03.fact165 h615
    exact h614
private theorem fact264 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact173 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact265 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact174 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact266 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact159 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact267 : ¬(PreconnectedSpace (sp9)) :=
  have _h623 : Nonempty (ℕ → Bool) := inferInstance
  have _h624 : Nonempty (sp10) := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact268 : CompactSpace (sp9) :=
  propLogic119 _ _ _ Shared03.fact211 Shared03.fact149 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact269 : T2Space (sp9) :=
  propLogic119 _ _ _ Shared03.fact227 Shared03.fact180 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (sp10)))
private theorem fact270 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ Shared03.fact189 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
private theorem fact271 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
private theorem fact272 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ Shared03.fact199 fact271 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
private theorem fact273 : ¬(LocallyConnectedSpace (sp10)) :=
  propLogic43 _ _ fact272 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(PreconnectedSpace (sp10)) := by
  have h639 : (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) → (PreconnectedSpace (sp10)) → (LocallyConnectedSpace (sp10)) := by
    clear * - 
    let X : Type _ := sp10
    intro h1 h2
    let : PreconnectedSpace (sp10) := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (sp10))
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (sp10))
  have h630 : ¬(PreconnectedSpace (sp10)) := propLogic61 (PreconnectedSpace (sp10)) (∃ o : LinearOrder (sp10), @OrderTopology (sp10) _ o.toPreorder) (LocallyConnectedSpace (sp10)) Shared03.fact165 fact273 h639
  exact h630
private theorem fact275 : ¬(SecondCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic4 _ _ Shared01.fact242 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact276 : ¬(SecondCountableTopology (sp6)) :=
  propLogic79 _ _ fact275 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact277 : ¬(Finite (sp6)) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact278 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact242 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact279 : ¬(Countable (sp6)) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp6)))
private theorem fact280 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic69 _ _ Shared01.fact225 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact281 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic69 _ _ Shared01.fact224 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact282 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic79 _ _ Shared01.fact240 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact283 : ∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic58 _ _ Shared01.fact226 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact284 : ¬(FirstCountableTopology (sp6)) :=
  propLogic69 _ _ Shared01.fact239 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact285 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic79 _ _ Shared01.fact233 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact286 : ¬(SequentialSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact246 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact287 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  propLogic164 _ _ _ _ Shared01.fact222 Shared01.fact223 Shared01.fact235 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact288 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic79 _ _ Shared01.fact235 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact289 : ¬(SeqCompactSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact245 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact290 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h671 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic41 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact291 : TopologyByExample.ContainsBetaNat (sp6) :=
  propLogic58 _ _ Shared01.fact227 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact292 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact244 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact293 : T2Space (sp6) :=
  propLogic1 _ _ Shared01.fact223 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact294 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic79 _ _ Shared01.fact228 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact295 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  propLogic8 _ _ _ fact293 fact294 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp6)))
private theorem fact296 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact243 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h686 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact298 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h689 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact299 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h693 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact300 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic4 _ _ fact299 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp6)))
private theorem fact301 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic79 _ _ Shared01.fact231 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact302 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic79 _ _ Shared01.fact238 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact303 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact241 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact304 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic69 _ _ Shared01.fact234 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact305 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic41 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
private theorem fact306 : PreconnectedSpace (sp6) :=
  propLogic0 _ _ fact305 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact307 : CompactSpace (sp6) :=
  have _h709 : Nonempty TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.nonempty
  propLogic1 _ _ Shared01.fact222 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
-- 0011000000001100000010000000: product(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (¬(Finite ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact9, fact10, fact11, fact8, fact12, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  Core.mk_realises 1060876 (dec_false fact0) (dec_false fact1) (dec_true fact2) (dec_true fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact8) (dec_true fact12) (dec_true fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060876 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact29, fact14⟩, realises31⟩
-- 0000000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-two-to-c))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), inferInstance, ⟨fact58, fact59⟩, realises36⟩
-- 0011000000011100000010000000: sum(omega-one-plus-one, product(cantor-set, fort-uncountable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(Finite ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (Cardinal.mk ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∀ S : Set (Set ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(SequentialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.RadialSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (SeqCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.ScatteredSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (ZeroDimensionalSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))))) ∧ (¬(ExtremallyDisconnected ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.FSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(∃ o : LinearOrder ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), @OrderTopology ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) ∧ (¬(PreconnectedSpace ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow ((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  Core.mk_realises 1062924 (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_true fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062924 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OmegaOne) ⊕ ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), inferInstance, ⟨fact88, fact89⟩, realises38⟩
-- 0000001000000010000010000000: sum(beta-nat-identified-pair, measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)))) := ⟨fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow ((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  Core.mk_realises 1065024 (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1065024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BetaNatIdentifiedPair.Space) ⊕ (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact118, fact119⟩, realises45⟩
-- 0000000000011100010010000000: sum(cantor-set, sum(fort-two-to-c, omega-one-plus-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(Finite ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Countable ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), @OrderTopology ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))))) := ⟨fact120, fact121, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact144, fact146, fact148, fact150, fact152, fact154, fact155, fact157, fact158, fact159, fact162, fact164, fact166, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  Core.mk_realises 1193984 (dec_false fact120) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_true fact141) (dec_true fact143) (dec_true fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_false fact154) (dec_false fact155) (dec_true fact157) (dec_false fact158) (dec_false fact159) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193984 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), inferInstance, ⟨fact170, fact172⟩, realises53⟩
-- 0000000000001100000110000000: product(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact182, fact183, fact184, fact181, fact185, fact186, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  Core.mk_realises 1585152 (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact181) (dec_true fact185) (dec_true fact186) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact202, fact187⟩, realises60⟩
-- 0000000000011100010110000000: sum(fort-two-to-c, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact203, fact204, fact122, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact205, fact145, fact147, fact149, fact151, fact153, fact206, fact156, fact207, fact208, fact161, fact163, fact165, fact167, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  Core.mk_realises 1718272 (dec_false fact203) (dec_false fact204) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_true fact140) (dec_true fact142) (dec_true fact205) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_true fact151) (dec_false fact153) (dec_true fact206) (dec_true fact156) (dec_false fact207) (dec_false fact208) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact160, fact171⟩, realises71⟩
-- 0011000000011100010110000000: sum(fort-uncountable, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(Finite ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.ScatteredSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∃ o : LinearOrder ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  Core.mk_realises 1718284 (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1718284 : Nat).testBit i.val) :=
  ⟨((OnePoint (WithDiscreteTopology ℝ)) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact238, fact239⟩, realises72⟩
-- 0011000000011100010010010000: sum(cantor-set, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(Finite ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)))) := ⟨fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  Core.mk_realises 9582604 (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582604 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (OnePoint TopologyByExample.OmegaOne)), inferInstance, ⟨fact268, fact269⟩, realises88⟩
-- 0011000000011100010110010000: omega-one-plus-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(Finite (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(Countable (OnePoint TopologyByExample.OmegaOne))) ∧ (Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (SeqCompactSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne)) ∧ (¬(ExtremallyDisconnected (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.FSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PreconnectedSpace (OnePoint TopologyByExample.OmegaOne))) := ⟨Shared03.fact184, Shared03.fact163, Shared03.fact148, Shared03.fact198, Shared03.fact191, Shared03.fact195, Shared03.fact164, Shared03.fact171, Shared03.fact158, Shared03.fact157, Shared03.fact172, Shared03.fact192, Shared03.fact197, Shared03.fact182, Shared03.fact156, Shared03.fact190, Shared03.fact186, Shared03.fact154, Shared03.fact188, Shared03.fact194, Shared03.fact201, Shared03.fact179, Shared03.fact183, Shared03.fact165, Shared03.fact173, Shared03.fact174, Shared03.fact159, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (OnePoint TopologyByExample.OmegaOne) = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  Core.mk_realises 10106892 (dec_false Shared03.fact184) (dec_false Shared03.fact163) (dec_true Shared03.fact148) (dec_true Shared03.fact198) (dec_false Shared03.fact191) (dec_false Shared03.fact195) (dec_false Shared03.fact164) (dec_false Shared03.fact171) (dec_false Shared03.fact158) (dec_false Shared03.fact157) (dec_false Shared03.fact172) (dec_true Shared03.fact192) (dec_true Shared03.fact197) (dec_true Shared03.fact182) (dec_false Shared03.fact156) (dec_false Shared03.fact190) (dec_false Shared03.fact186) (dec_true Shared03.fact154) (dec_false Shared03.fact188) (dec_true Shared03.fact194) (dec_true Shared03.fact201) (dec_false Shared03.fact179) (dec_false Shared03.fact183) (dec_true Shared03.fact165) (dec_false Shared03.fact173) (dec_false Shared03.fact174) (dec_false Shared03.fact159) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106892 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OmegaOne), inferInstance, ⟨Shared03.fact149, Shared03.fact180⟩, realises92⟩
-- 0000001000000110000000000001: uniform-cone(measure-algebra-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space))) := ⟨fact277, fact279, fact280, fact281, fact282, fact278, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact295, fact294, fact296, fact297, fact298, fact300, fact299, fact301, fact302, fact303, fact304, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)) = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  Core.mk_realises 134242368 (dec_false fact277) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact278) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact295) (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact300) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.MeasureAlgebraTwoToC.Space)), inferInstance, ⟨fact307, fact293⟩, realises149⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
