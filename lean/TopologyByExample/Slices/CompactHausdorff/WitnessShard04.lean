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
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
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
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp2 := (TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp4 := TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp6 := (ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp7 := (ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private theorem fact0 : ¬(SecondCountableTopology (sp4)) :=
  propLogic107 _ _ Shared03.fact57 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact1 : ¬(Finite (sp4)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact2 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic106 _ _ Shared03.fact69 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact3 : ¬(Countable (sp4)) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp4)))
private theorem fact4 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic106 _ _ Shared03.fact45 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact5 : ¬(TopologyByExample.WeightAtMostContinuum (sp4)) :=
  propLogic106 _ _ Shared03.fact44 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic107 _ _ Shared03.fact49 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact7 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic106 _ _ Shared03.fact52 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact8 : ¬(FirstCountableTopology (sp4)) :=
  propLogic106 _ _ Shared03.fact51 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact9 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic107 _ _ Shared03.fact62 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact10 : ¬(SequentialSpace (sp4)) :=
  propLogic106 _ _ Shared03.fact61 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact11 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic151 _ _ _ _ Shared03.fact41 Shared03.fact43 Shared03.fact53 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact12 : ¬(TopologyByExample.RadialSpace (sp4)) :=
  propLogic107 _ _ Shared03.fact53 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact13 : SeqCompactSpace (sp4) :=
  propLogic104 _ _ Shared03.fact64 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact14 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h30 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic83 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact15 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic106 _ _ Shared03.fact47 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact16 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic106 _ _ Shared03.fact67 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact17 : T2Space (sp4) :=
  propLogic1 _ _ Shared03.fact43 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact18 : ¬(CompletelyNormalSpace (sp4)) :=
  propLogic69 _ _ Shared03.fact67 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact19 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic24 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp4)))
private theorem fact20 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic106 _ _ Shared03.fact66 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact21 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h45 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic71 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h48 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic71 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact23 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h52 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic71 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact24 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact25 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic107 _ _ Shared03.fact58 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact26 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic107 _ _ Shared03.fact55 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact27 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic106 _ _ Shared03.fact56 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact28 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic106 _ _ Shared03.fact50 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact29 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic83 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact30 : PreconnectedSpace (sp4) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact31 : CompactSpace (sp4) :=
  have _h68 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic1 _ _ Shared03.fact41 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact32 : ¬(SecondCountableTopology (sp6)) :=
  have _h72 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ Shared03.fact57 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact33 : ¬(Finite (sp6)) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp6)))
private theorem fact34 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact35 : ¬(Countable (sp6)) :=
  have _h76 : Nonempty (ℕ → Bool) := inferInstance
  have _h77 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ fact34 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact36 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  have _h80 : Nonempty (ℕ → Bool) := inferInstance
  have _h81 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic86 _ _ _ Shared03.fact45 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact37 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  have _h84 : Nonempty (ℕ → Bool) := inferInstance
  have _h85 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic86 _ _ _ Shared03.fact44 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact38 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  have _h88 : Nonempty (ℕ → Bool) := inferInstance
  have _h89 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic86 _ _ _ Shared03.fact49 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact39 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  have _h92 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ Shared03.fact69 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact40 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h95 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ Shared03.fact52 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact41 : ¬(FirstCountableTopology (sp6)) :=
  have _h98 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ Shared03.fact51 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact42 : T1Space (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact134 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact43 : SeqCompactSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact132 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact44 : ¬(Finite (ℕ → Bool)) :=
  propLogic11 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact45 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic13 _ _ _ fact43 fact44 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact46 : ¬(TopologyByExample.RadialSpace (sp6)) :=
  propLogic145 _ _ _ _ _ _ _ fact42 Shared03.fact53 fact45 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact47 : ¬(FrechetUrysohnSpace (sp6)) :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp6)))
private theorem fact48 : ¬(SequentialSpace (sp6)) :=
  have _h113 : Nonempty (ℕ → Bool) := inferInstance
  have _h114 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic146 _ _ _ Shared03.fact61 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact49 : ¬(TopologyByExample.CountablyTightSpace (sp6)) :=
  have _h117 : Nonempty (ℕ → Bool) := inferInstance
  have _h118 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic146 _ _ _ Shared03.fact53 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact50 : SeqCompactSpace (sp6) :=
  propLogic144 _ _ _ fact43 Shared03.fact64 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact51 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  have _h123 : Nonempty (ℕ → Bool) := inferInstance
  have _h124 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic88 _ _ _ fact45 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact52 : T2Space (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact133 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact53 : T2Space (sp6) :=
  propLogic144 _ _ _ fact52 Shared03.fact43 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact54 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic50 _ _ _ fact53 fact50 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp6)))
private theorem fact55 : ¬(PerfectlyNormalSpace (sp6)) :=
  have _h133 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ Shared03.fact67 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact56 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp6)) :=
  have _h136 : Nonempty (ℕ → Bool) := inferInstance
  have _h137 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic146 _ _ _ Shared03.fact48 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact57 : FirstCountableTopology (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact129 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact58 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic114 _ _ Shared03.fact117 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact59 : ¬(CompletelyNormalSpace (sp6)) :=
  propLogic115 _ _ _ _ _ _ _ _ _ Shared03.fact67 fact42 fact57 fact58 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact60 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  have _h146 : Nonempty (ℕ → Bool) := inferInstance
  have _h147 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic146 _ _ _ Shared03.fact66 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact61 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic114 _ _ Shared03.fact117 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact62 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  have _h152 : Nonempty (ℕ → Bool) := inferInstance
  have _h153 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ fact61 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact63 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact115 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact64 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ Shared03.fact41 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact65 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic4 _ _ _ _ fact64 Shared03.fact43 Shared03.fact63 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact66 : ZeroDimensionalSpace (sp6) :=
  propLogic144 _ _ _ fact63 fact65 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact67 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic12 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact68 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic6 _ _ _ fact52 fact67 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact69 : ¬(ExtremallyDisconnected (sp6)) :=
  have _h168 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic69 _ _ fact68 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact70 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact116 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact71 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ _ fact70 fact52 fact45 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact72 : ¬(TopologyByExample.FSpace (sp6)) :=
  have _h175 : Nonempty (ℕ → Bool) := inferInstance
  have _h176 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic147 _ _ _ fact71 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := by
  have h179 : (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) → (CompletelyNormalSpace (sp6)) := by
    clear * - 
    let X : Type _ := sp6
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp6))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp6))
  have h178 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) := propLogic11 (CompletelyNormalSpace (sp6)) (∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) fact59 h179
  exact h178
private theorem fact74 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  have _h181 : Nonempty (ℕ → Bool) := inferInstance
  have _h182 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic86 _ _ _ Shared03.fact55 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact75 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  have _h185 : Nonempty (ℕ → Bool) := inferInstance
  have _h186 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic86 _ _ _ Shared03.fact56 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact76 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  have _h189 : Nonempty (ℕ → Bool) := inferInstance
  have _h190 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic86 _ _ _ Shared03.fact50 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact77 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic106 _ _ Shared03.fact118 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact78 : ¬(PreconnectedSpace (sp6)) :=
  have _h195 : Nonempty (ℕ → Bool) := inferInstance
  have _h196 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic81 _ _ _ fact77 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact79 : CompactSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact113 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact80 : CompactSpace (sp6) :=
  propLogic144 _ _ _ fact79 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact81 : ¬(Finite (sp3)) :=
  propLogic63 _ _ _ Shared03.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact82 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact83 : ¬(Countable (sp3)) :=
  propLogic5 _ _ fact82 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp3)))
private theorem fact84 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ Shared03.fact45 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact85 : ¬(TopologyByExample.WeightAtMostContinuum (sp3)) :=
  propLogic63 _ _ _ Shared03.fact44 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact86 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact49 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact87 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact88 : ¬(FirstCountableTopology (sp3)) :=
  propLogic63 _ _ _ Shared03.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact89 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact62 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact90 : ¬(SequentialSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact61 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : TopologyByExample.RadialSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact68 Shared00.fact79 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact93 : SeqCompactSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact64 Shared00.fact81 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact94 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  propLogic93 _ _ _ Shared03.fact65 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic68 _ _ _ Shared03.fact47 Shared00.fact45 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(PerfectlyNormalSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact67 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact97 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact48 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact98 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact42 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact66 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact100 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact80 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact83 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact102 : ¬(ExtremallyDisconnected (sp3)) :=
  propLogic63 _ _ _ Shared03.fact60 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact103 : ¬(TopologyByExample.FSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact59 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  propLogic70 _ _ _ _ _ Shared03.fact41 Shared00.fact41 Shared00.fact75 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact105 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact106 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact56 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  propLogic63 _ _ _ Shared03.fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact108 : ¬(PreconnectedSpace (sp3)) :=
  have _h257 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  have _h258 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact109 : CompactSpace (sp3) :=
  propLogic65 _ _ _ Shared03.fact41 Shared00.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact110 : T2Space (sp3) :=
  propLogic65 _ _ _ Shared03.fact43 Shared00.fact61 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : ¬(Finite (sp1)) :=
  propLogic81 _ _ _ Shared03.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact112 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact69 («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact113 : ¬(Countable (sp1)) :=
  propLogic5 _ _ fact112 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp1)))
private theorem fact114 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  propLogic81 _ _ _ Shared03.fact45 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact115 : ¬(TopologyByExample.WeightAtMostContinuum (sp1)) :=
  propLogic81 _ _ _ Shared03.fact44 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact116 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact49 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact117 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic81 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact118 : ¬(FirstCountableTopology (sp1)) :=
  propLogic81 _ _ _ Shared03.fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact119 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact62 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact120 : ¬(SequentialSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact61 («conditional_rule.sum-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact121 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact53 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact122 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem fact123 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact124 : TopologyByExample.RadialSpace (sp1) :=
  propLogic82 _ _ _ Shared03.fact68 fact123 («conditional_rule.sum-radial» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact125 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem fact126 : SeqCompactSpace (sp1) :=
  propLogic82 _ _ _ Shared03.fact64 fact125 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact127 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  propLogic88 _ _ _ Shared03.fact65 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact128 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic84 _ _ _ Shared00.fact140 Shared00.fact141 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem fact129 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic50 _ _ _ fact128 fact125 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact130 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic89 _ _ _ Shared03.fact47 fact129 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact131 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact67 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact132 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact48 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact133 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic69 _ _ Shared00.fact139 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact134 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic86 _ _ _ fact133 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact135 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact66 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact136 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic138 _ _ Shared00.fact143 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem fact137 : TopologyByExample.ScatteredSpace (sp1) :=
  propLogic82 _ _ _ Shared03.fact63 fact136 («conditional_rule.sum-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact138 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic91 _ _ _ Shared00.fact148 Shared00.fact141 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact139 : ZeroDimensionalSpace (sp1) :=
  propLogic82 _ _ _ fact65 fact138 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact140 : ¬(ExtremallyDisconnected (sp1)) :=
  propLogic81 _ _ _ Shared03.fact60 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact141 : ¬(TopologyByExample.FSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact59 («conditional_rule.sum-f-space» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact142 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic83 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h326 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h325 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic11 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact133 h326
  exact h325
private theorem fact144 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  propLogic123 _ _ _ _ _ Shared03.fact41 fact142 fact143 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact145 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact146 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact56 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact147 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  propLogic81 _ _ _ Shared03.fact50 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact148 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ Shared03.fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact149 : TotallyDisconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic18 _ _ _ Shared03.fact63 fact148 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact150 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic138 _ _ Shared00.fact144 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem fact151 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic18 _ _ _ fact136 fact150 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact152 : TotallyDisconnectedSpace (sp1) :=
  propLogic82 _ _ _ fact149 fact151 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact153 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ Shared03.fact49 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact154 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ fact153 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact155 : ¬(PreconnectedSpace (sp1)) :=
  propLogic6 _ _ _ fact152 fact154 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp1)))
private theorem fact156 : CompactSpace (sp1) :=
  propLogic82 _ _ _ Shared03.fact41 fact142 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact157 : T2Space (sp1) :=
  propLogic82 _ _ _ Shared03.fact43 fact128 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact158 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.hasNontrivialConvergentSequence
private theorem fact159 : ¬(Finite TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic53 _ _ fact158 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact160 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_countablyTightSpace
private theorem fact161 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic11 _ _ fact160 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact162 : ¬(Countable TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact163 : CompactSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.compactSpace
private theorem fact164 : T2Space TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.t2Space
private theorem fact165 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space) := TopologyByExample.ClosedLongRayCPlus.not_weightAtMostContinuum
private theorem fact166 : ¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum) :=
  propLogic2 _ _ _ _ fact163 fact164 fact165 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h3 := h3))
private theorem fact167 : ¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic15 _ _ _ _ fact163 fact164 fact166 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact168 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic11 _ _ fact167 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact169 : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := TopologyByExample.ClosedLongRayCPlus.preconnectedSpace
private theorem fact170 : ∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder := TopologyByExample.ClosedLongRayCPlus.linearlyOrderable
private theorem fact171 : ¬(SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
  have h369 : (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) → (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
    intro h1 h2 h3
    let : PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space := h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := h3) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
    | exact («conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)
  have h366 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) := propLogic125 (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SecondCountableTopology TopologyByExample.ClosedLongRayCPlus.Space) (TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space) fact169 fact170 fact171 h369
  exact h366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h372 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h371 : TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) fact170 h372
    exact h371
private theorem fact174 : ¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic57 _ _ _ _ _ fact163 fact164 fact173 fact166 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.ClosedLongRayCPlus.Space)) (h4 := h4))
private theorem fact175 : ¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic11 _ _ fact160 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact176 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact177 : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h381 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) → (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h378 : SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic26 (CountablyCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) fact170 fact177 h381
    exact h378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := by
  first
  | infer_instance
  |
    have h384 : (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.ClosedLongRayCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)
    have h383 : CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) fact170 h384
    exact h383
private theorem fact180 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact181 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic17 _ _ _ fact177 fact167 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact182 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic49 _ _ _ _ fact163 fact164 fact176 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact183 : T1Space TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact184 : ¬(DiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic21 _ _ _ fact163 fact159 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact185 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic17 _ _ _ fact169 fact184 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact186 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic20 _ _ _ fact183 fact185 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact187 : ¬(IndiscreteTopology TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic5 _ _ fact171 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact188 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic17 _ _ _ fact169 fact187 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact189 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact190 : ¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic6 _ _ _ fact164 fact189 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact191 : TopologyByExample.RealcompactSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic30 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact192 : CompletelyRegularSpace TopologyByExample.ClosedLongRayCPlus.Space :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact193 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic14 _ _ _ _ fact192 fact164 fact158 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact194 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic11 _ _ fact174 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact195 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact196 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) :=
  propLogic11 _ _ fact195 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedLongRayCPlus.Space)))
private theorem fact197 : ¬(Finite (sp7)) :=
  propLogic81 _ _ _ fact44 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact198 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact69 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact199 : ¬(Countable (sp7)) :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact200 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic86 _ _ _ Shared03.fact45 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact201 : ¬(TopologyByExample.WeightAtMostContinuum (sp7)) :=
  propLogic86 _ _ _ Shared03.fact44 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact49 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact203 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic86 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact204 : ¬(FirstCountableTopology (sp7)) :=
  propLogic86 _ _ _ Shared03.fact51 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact205 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact62 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact206 : ¬(SequentialSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact61 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact207 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact53 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact208 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h442 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h441 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic1 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact208 h442
    exact h441
private theorem fact210 : TopologyByExample.RadialSpace (sp7) :=
  propLogic82 _ _ _ fact209 Shared03.fact68 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact211 : SeqCompactSpace (sp7) :=
  propLogic82 _ _ _ fact43 Shared03.fact64 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact212 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  propLogic88 _ _ _ fact45 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h451 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h450 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact208 h451
    exact h450
private theorem fact214 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic7 _ _ fact213 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact215 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic89 _ _ _ fact214 Shared03.fact47 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact216 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact67 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact217 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact48 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact218 : CompletelyNormalSpace (sp7) :=
  propLogic82 _ _ _ fact213 Shared03.fact46 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact219 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact66 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact220 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  propLogic81 _ _ _ fact61 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact221 : ZeroDimensionalSpace (sp7) :=
  propLogic82 _ _ _ fact63 fact65 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact222 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic81 _ _ _ fact68 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact223 : ¬(TopologyByExample.FSpace (sp7)) :=
  propLogic81 _ _ _ fact71 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h471 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder)))
    have h470 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := propLogic133 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact79 Shared03.fact41 fact208 Shared03.fact42 h471
    exact h470
private theorem fact225 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact55 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact226 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact56 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact227 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic86 _ _ _ Shared03.fact50 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact228 : ¬(PreconnectedSpace (sp7)) :=
  have _h479 : Nonempty (ℕ → Bool) := inferInstance
  have _h480 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact229 : CompactSpace (sp7) :=
  propLogic82 _ _ _ fact79 Shared03.fact41 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact230 : T2Space (sp7) :=
  propLogic82 _ _ _ fact52 Shared03.fact43 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact231 : NormalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ Shared03.fact46 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact232 : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic152 _ _ _ _ fact148 fact231 Shared03.fact67 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact233 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ Shared03.fact57 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact234 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 _ _ _ fact65 fact233 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact235 : ¬(SecondCountableTopology (sp0)) :=
  have _h496 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic69 _ _ Shared00.fact67 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact236 : ¬(Finite (sp0)) :=
  propLogic5 _ _ fact235 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact237 : ¬(Countable (sp0)) :=
  have _h500 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h501 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact51 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact238 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogic138 _ _ Shared01.fact114 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact239 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum :=
  propLogic104 _ _ fact238 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact240 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic3 _ _ _ Shared00.fact40 fact239 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) (h1 := h1) (h2 := h2))
private theorem fact241 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogic139 _ _ _ _ Shared01.fact129 Shared01.fact127 Shared01.fact130 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact242 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic104 _ _ fact241 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact243 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic3 _ _ _ Shared00.fact82 fact242 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact244 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h516 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h517 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact48 («conditional_rule.product-metrizable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact245 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic138 _ _ Shared01.fact118 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact246 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic104 _ _ fact245 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact247 : TopologicalSpace.SeparableSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact46 fact246 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact248 : ∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp0)))
private theorem fact249 : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic85 _ _ _ Shared01.fact128 Shared01.fact122 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact250 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic106 _ _ fact249 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact251 : ¬(FirstCountableTopology (sp0)) :=
  have _h532 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic69 _ _ fact250 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact252 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
private theorem fact253 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic107 _ _ fact252 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact254 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h538 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h539 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic62 _ _ _ fact253 («conditional_rule.product-radial-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact255 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic5 _ _ fact254 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact256 : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic11 _ _ fact252 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact257 : ¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic106 _ _ fact256 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact258 : ¬(SequentialSpace (sp0)) :=
  have _h547 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h548 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic62 _ _ _ fact257 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact259 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic83 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact260 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic84 _ _ _ Shared01.fact127 Shared01.fact129 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact261 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) :=
  propLogic151 _ _ _ _ fact259 fact260 fact252 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact262 : ¬(TopologyByExample.CountablyTightSpace (sp0)) :=
  have _h557 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h558 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic62 _ _ _ fact261 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact263 : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic0 _ _ Shared01.fact120 (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact264 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic104 _ _ fact263 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact265 : SeqCompactSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact81 fact264 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact266 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h567 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h568 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic93 _ _ _ Shared00.fact73 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact267 : T2Space (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact268 : T2Space (sp0) :=
  propLogic3 _ _ _ Shared00.fact61 fact267 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact269 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic50 _ _ _ fact268 fact265 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact270 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h577 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic69 _ _ Shared00.fact47 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact271 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h580 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h581 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic94 _ _ _ Shared00.fact74 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact272 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h584 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic69 _ _ Shared00.fact42 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact273 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h587 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h588 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic94 _ _ _ Shared00.fact50 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact274 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h591 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h592 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact80 («conditional_rule.product-scattered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact275 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h595 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h596 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact83 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact276 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h599 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic69 _ _ Shared00.fact66 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact277 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h602 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h603 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic94 _ _ _ Shared00.fact69 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact278 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h606 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h607 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic95 _ _ _ _ _ Shared00.fact41 Shared00.fact75 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact279 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h610 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h611 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact59 («conditional_rule.product-dyadic» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact280 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h614 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h615 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact60 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact281 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h618 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h619 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) := inferInstance
  propLogic63 _ _ _ Shared00.fact49 («conditional_rule.product-corson-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact282 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic83 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact283 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact284 : PreconnectedSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact44 fact283 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact285 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)) :=
  have _h629 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact286 : CompactSpace (sp0) :=
  propLogic3 _ _ _ Shared00.fact41 fact285 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))
private theorem fact287 : ¬(SecondCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared01.fact126 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact288 : ¬(SecondCountableTopology (sp5)) :=
  have _h636 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact287 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact289 : ¬(Finite (sp5)) :=
  propLogic5 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact290 : ¬(Countable (sp5)) :=
  have _h640 : Nonempty (ℕ → Bool) := inferInstance
  have _h641 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ fact34 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact291 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact292 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact291 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact293 : Cardinal.mk (sp5) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ fact292 fact238 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)) (h1 := h1) (h2 := h2))
private theorem fact294 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact136 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact295 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic144 _ _ _ fact294 fact241 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact296 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared01.fact124 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact297 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact298 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h656 : Nonempty (ℕ → Bool) := inferInstance
  have _h657 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic86 _ _ _ fact297 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact299 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic104 _ _ Shared03.fact131 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact300 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic144 _ _ _ fact299 fact245 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact301 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact302 : ¬(FirstCountableTopology (sp5)) :=
  have _h666 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact249 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact303 : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
private theorem fact304 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h670 : Nonempty (ℕ → Bool) := inferInstance
  have _h671 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic146 _ _ _ fact303 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact305 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic5 _ _ fact304 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact306 : ¬(SequentialSpace (sp5)) :=
  have _h675 : Nonempty (ℕ → Bool) := inferInstance
  have _h676 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic146 _ _ _ fact256 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact307 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h679 : Nonempty (ℕ → Bool) := inferInstance
  have _h680 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic146 _ _ _ fact252 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact308 : SeqCompactSpace (sp5) :=
  propLogic144 _ _ _ fact43 fact263 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact309 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h685 : Nonempty (ℕ → Bool) := inferInstance
  have _h686 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic88 _ _ _ fact45 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact310 : T2Space (sp5) :=
  propLogic144 _ _ _ fact52 fact260 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact311 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic50 _ _ _ fact310 fact308 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact312 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h693 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact296 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact313 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ Shared01.fact123 («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact314 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h698 : Nonempty (ℕ → Bool) := inferInstance
  have _h699 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic146 _ _ _ fact313 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact315 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic115 _ _ _ _ _ _ _ _ _ fact296 fact42 fact57 fact58 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact316 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic11 _ _ fact252 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact317 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h706 : Nonempty (ℕ → Bool) := inferInstance
  have _h707 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic146 _ _ _ fact316 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact318 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h710 : Nonempty (ℕ → Bool) := inferInstance
  have _h711 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ fact61 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact319 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
private theorem fact320 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact321 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic34 _ _ _ _ Shared01.fact127 fact320 Shared01.fact129 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact322 : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic91 _ _ _ fact321 Shared01.fact129 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact323 : ZeroDimensionalSpace (sp5) :=
  propLogic144 _ _ _ fact63 fact322 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact324 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h722 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic69 _ _ fact68 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact325 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h725 : Nonempty (ℕ → Bool) := inferInstance
  have _h726 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic147 _ _ _ fact71 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h730 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * - 
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h729 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogic5 (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) fact303 h730
  exact h729
private theorem fact327 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h731 : Nonempty (ℕ → Bool) := inferInstance
  have _h732 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic153 _ _ _ _ _ fact259 fact326 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact328 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic138 _ _ Shared01.fact125 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact329 : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic141 _ _ Shared01.fact117 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact330 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic24 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact331 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  have _h741 : Nonempty (ℕ → Bool) := inferInstance
  have _h742 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic86 _ _ _ fact330 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact332 : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic138 _ _ Shared01.fact119 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact333 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic21 _ _ _ fact332 fact297 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
private theorem fact334 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h749 : Nonempty (ℕ → Bool) := inferInstance
  have _h750 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic86 _ _ _ fact333 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact335 : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact303 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact336 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact337 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h757 : Nonempty (ℕ → Bool) := inferInstance
  have _h758 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic86 _ _ _ fact336 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact338 : ¬(PreconnectedSpace (sp5)) :=
  have _h761 : Nonempty (ℕ → Bool) := inferInstance
  have _h762 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  propLogic81 _ _ _ fact77 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact339 : CompactSpace (sp5) :=
  propLogic144 _ _ _ fact79 fact259 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact340 : ¬(Finite TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact341 : ¬(Finite (sp2)) :=
  propLogic63 _ _ _ fact340 («conditional_rule.sum-finite» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact342 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic138 _ _ Shared01.fact128 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact343 : T1Space (sp2) :=
  propLogic65 _ _ _ fact342 Shared02.fact179 («conditional_rule.sum-t1» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact344 : NormalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic150 _ _ _ _ Shared01.fact127 Shared01.fact129 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact345 : NormalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic30 _ _ _ Shared02.fact175 Shared02.fact178 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact346 : NormalSpace (sp2) :=
  propLogic65 _ _ _ fact344 fact345 («conditional_rule.sum-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact347 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic63 _ _ _ fact296 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact348 : ¬(Countable (sp2)) :=
  propLogic152 _ _ _ _ fact343 fact346 fact347 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp2)))
private theorem fact349 : Cardinal.mk (sp2) ≤ Cardinal.continuum :=
  propLogic65 _ _ _ fact238 Shared02.fact174 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact350 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic65 _ _ _ fact241 Shared02.fact206 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact351 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic63 _ _ _ fact297 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact352 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic65 _ _ _ fact245 Shared02.fact188 («conditional_rule.sum-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact353 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact332 Shared02.fact189 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact354 : ¬(FirstCountableTopology (sp2)) :=
  propLogic63 _ _ _ fact249 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact355 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic63 _ _ _ fact335 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact356 : ¬(SequentialSpace (sp2)) :=
  propLogic63 _ _ _ fact256 («conditional_rule.sum-sequential» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact357 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic63 _ _ _ fact252 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact358 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic63 _ _ _ fact303 («conditional_rule.sum-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact359 : SeqCompactSpace (sp2) :=
  propLogic65 _ _ _ fact263 Shared02.fact197 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact360 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ Shared01.fact115 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact361 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinRajagopalan :=
  propLogic13 _ _ _ Shared01.fact120 fact360 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
private theorem fact362 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactFranklinRajagopalan :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact363 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic93 _ _ _ fact362 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact364 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic50 _ _ _ fact260 fact263 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact365 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic68 _ _ _ fact364 Shared02.fact185 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact366 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic63 _ _ _ fact313 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact367 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic61 _ _ _ Shared02.fact176 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact368 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic63 _ _ _ fact316 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact369 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic65 _ _ _ fact328 Shared02.fact177 («conditional_rule.sum-scattered» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact370 : ZeroDimensionalSpace (sp2) :=
  propLogic65 _ _ _ fact322 Shared02.fact207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact371 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ Shared01.fact120 fact360 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact372 : ¬(ExtremallyDisconnected TopologyByExample.FranklinRajagopalan) :=
  propLogic6 _ _ _ Shared01.fact127 fact371 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact373 : ¬(ExtremallyDisconnected TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic69 _ _ fact372 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact374 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic63 _ _ _ fact373 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact375 : CompletelyRegularSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic150 _ _ _ _ Shared01.fact127 Shared01.fact129 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.FranklinRajagopalan)))
private theorem fact376 : ¬(TopologyByExample.FSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic125 _ _ _ _ fact375 fact332 fact373 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h3 := h3))
private theorem fact377 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic63 _ _ _ fact376 («conditional_rule.sum-f-space» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact378 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact259 Shared02.fact175 fact326 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact379 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic63 _ _ _ fact330 («conditional_rule.sum-dyadic» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact380 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact333 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact381 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact336 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact382 : ¬(PreconnectedSpace (sp2)) :=
  have _h851 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  have _h852 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact383 : CompactSpace (sp2) :=
  propLogic65 _ _ _ fact259 Shared02.fact175 («conditional_rule.sum-compact» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
private theorem fact384 : T2Space (sp2) :=
  propLogic65 _ _ _ fact260 Shared02.fact178 («conditional_rule.sum-t2» (X := (TopologyByExample.CompactFranklinRajagopalan)) (Y := (TopologyByExample.FranklinCompact.Space)))
-- 0000000000001100000000000001: uniform-cone(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space))) := ⟨fact1, fact3, fact4, fact5, fact6, fact2, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact19, fact18, fact20, fact21, fact22, fact24, fact23, fact25, fact26, fact27, fact28, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  Core.mk_realises 134230016 (dec_false fact1) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact2) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact19) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_true fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact31, fact17⟩, realises11⟩
-- 0000000000001100000010000000: product(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness12 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact33, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact47, fact48, fact49, fact46, fact50, fact51, fact54, fact55, fact56, fact59, fact60, fact62, fact66, fact69, fact72, fact73, fact74, fact75, fact76, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises12 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  Core.mk_realises 1060864 (dec_false fact33) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact46) (dec_true fact50) (dec_true fact51) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_true fact66) (dec_false fact69) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow12 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060864 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact80, fact53⟩, realises12⟩
-- 0000000000011100000000000000: sum(closed-ordinal-c-plus, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact81, fact83, fact84, fact85, fact86, fact82, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact82) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact109, fact110⟩, realises14⟩
-- 0000000000011100000110000000: sum(closed-ordinal-c-plus, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (ZeroDimensionalSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact111, fact113, fact114, fact115, fact116, fact112, fact117, fact118, fact119, fact120, fact121, fact124, fact126, fact127, fact130, fact131, fact132, fact134, fact135, fact137, fact139, fact140, fact141, fact144, fact145, fact146, fact147, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  Core.mk_realises 1587200 (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact112) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact124) (dec_true fact126) (dec_true fact127) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact134) (dec_false fact135) (dec_true fact137) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1587200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact156, fact157⟩, realises17⟩
-- 0000000000011100010000010001: closed-long-ray-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedLongRayCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedLongRayCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedLongRayCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedLongRayCPlus.Space, @OrderTopology TopologyByExample.ClosedLongRayCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedLongRayCPlus.Space)) ∧ (PreconnectedSpace TopologyByExample.ClosedLongRayCPlus.Space) := ⟨fact159, fact162, fact166, fact165, fact168, fact172, fact174, fact167, fact176, fact175, fact160, fact173, fact178, fact158, fact180, fact181, fact182, fact179, fact161, fact186, fact188, fact190, fact193, fact170, fact194, fact196, fact195, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.ClosedLongRayCPlus.Space) = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  Core.mk_realises 142751744 (dec_false fact159) (dec_false fact162) (dec_false fact166) (dec_false fact165) (dec_false fact168) (dec_false fact172) (dec_false fact174) (dec_false fact167) (dec_false fact176) (dec_false fact175) (dec_false fact160) (dec_true fact173) (dec_true fact178) (dec_true fact158) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_true fact179) (dec_false fact161) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact193) (dec_true fact170) (dec_false fact194) (dec_false fact196) (dec_false fact195) (dec_true fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedLongRayCPlus.Space), inferInstance, ⟨fact163, fact164⟩, realises21⟩
-- 0000000000011100010010010000: sum(cantor-set, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨fact197, fact199, fact200, fact201, fact202, fact198, fact203, fact204, fact205, fact206, fact207, fact210, fact211, fact212, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  Core.mk_realises 9582592 (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact198) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9582592 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, ⟨fact229, fact230⟩, realises23⟩
-- 0000000000011100010110010000: closed-ordinal-c-plus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space)) := ⟨Shared03.fact58, fact232, Shared03.fact45, Shared03.fact44, Shared03.fact49, Shared03.fact69, Shared03.fact52, Shared03.fact51, Shared03.fact62, Shared03.fact61, Shared03.fact53, Shared03.fact68, Shared03.fact64, Shared03.fact65, Shared03.fact47, Shared03.fact67, Shared03.fact48, Shared03.fact46, Shared03.fact66, Shared03.fact63, fact65, Shared03.fact60, Shared03.fact59, Shared03.fact42, Shared03.fact55, Shared03.fact56, Shared03.fact50, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (TopologyByExample.ClosedOrdinalCPlus.Space) = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  Core.mk_realises 10106880 (dec_false Shared03.fact58) (dec_false fact232) (dec_false Shared03.fact45) (dec_false Shared03.fact44) (dec_false Shared03.fact49) (dec_false Shared03.fact69) (dec_false Shared03.fact52) (dec_false Shared03.fact51) (dec_false Shared03.fact62) (dec_false Shared03.fact61) (dec_false Shared03.fact53) (dec_true Shared03.fact68) (dec_true Shared03.fact64) (dec_true Shared03.fact65) (dec_false Shared03.fact47) (dec_false Shared03.fact67) (dec_false Shared03.fact48) (dec_true Shared03.fact46) (dec_false Shared03.fact66) (dec_true Shared03.fact63) (dec_true fact65) (dec_false Shared03.fact60) (dec_false Shared03.fact59) (dec_true Shared03.fact42) (dec_false Shared03.fact55) (dec_false Shared03.fact56) (dec_false Shared03.fact50) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10106880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedOrdinalCPlus.Space), inferInstance, ⟨Shared03.fact41, Shared03.fact43⟩, realises25⟩
-- 0000000011111100110000000111: compact-supercontinuum-star
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(Finite TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Countable TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) ∧ (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) := ⟨Shared03.fact89, Shared03.fact83, Shared03.fact75, Shared03.fact74, Shared03.fact104, Shared03.fact82, Shared03.fact84, Shared03.fact96, Shared03.fact80, Shared03.fact85, Shared03.fact86, Shared03.fact81, Shared03.fact109, Shared03.fact100, Shared03.fact79, Shared03.fact106, Shared03.fact76, Shared03.fact77, Shared03.fact101, Shared03.fact108, Shared03.fact107, Shared03.fact94, Shared03.fact95, Shared03.fact103, Shared03.fact91, Shared03.fact70, Shared03.fact71, Shared03.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.CompactSupercontinuumStar.Space) = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  Core.mk_realises 235093760 (dec_false Shared03.fact89) (dec_false Shared03.fact83) (dec_false Shared03.fact75) (dec_false Shared03.fact74) (dec_false Shared03.fact104) (dec_false Shared03.fact82) (dec_false Shared03.fact84) (dec_false Shared03.fact96) (dec_true Shared03.fact80) (dec_true Shared03.fact85) (dec_true Shared03.fact86) (dec_true Shared03.fact81) (dec_true Shared03.fact109) (dec_true Shared03.fact100) (dec_false Shared03.fact79) (dec_false Shared03.fact106) (dec_true Shared03.fact76) (dec_true Shared03.fact77) (dec_false Shared03.fact101) (dec_false Shared03.fact108) (dec_false Shared03.fact107) (dec_false Shared03.fact94) (dec_false Shared03.fact95) (dec_false Shared03.fact103) (dec_false Shared03.fact91) (dec_true Shared03.fact70) (dec_true Shared03.fact71) (dec_true Shared03.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CompactSupercontinuumStar.Space), inferInstance, ⟨Shared03.fact72, Shared03.fact73⟩, realises45⟩
-- 0011011000001100000000000001: product(helly-space, uniform-cone(compact-franklin-rajagopalan))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (Cardinal.mk ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (∀ S : Set (Set ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(SequentialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (SeqCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), @OrderTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))))) ∧ (PreconnectedSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact236, fact237, fact240, fact243, fact244, fact247, fact248, fact251, fact255, fact258, fact262, fact254, fact265, fact266, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))) = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  Core.mk_realises 134230124 (dec_false fact236) (dec_false fact237) (dec_true fact240) (dec_true fact243) (dec_false fact244) (dec_true fact247) (dec_true fact248) (dec_false fact251) (dec_false fact255) (dec_false fact258) (dec_false fact262) (dec_false fact254) (dec_true fact265) (dec_true fact266) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230124 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.UniformCone (TopologyByExample.CompactFranklinRajagopalan))), inferInstance, ⟨fact286, fact268⟩, realises153⟩
-- 0011011000001100000010000000: product(cantor-set, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact289, fact290, fact293, fact295, fact298, fact300, fact301, fact302, fact305, fact306, fact307, fact304, fact308, fact309, fact311, fact312, fact314, fact315, fact317, fact318, fact323, fact324, fact325, fact327, fact331, fact334, fact337, fact338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  Core.mk_realises 1060972 (dec_false fact289) (dec_false fact290) (dec_true fact293) (dec_true fact295) (dec_false fact298) (dec_true fact300) (dec_true fact301) (dec_false fact302) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact304) (dec_true fact308) (dec_true fact309) (dec_false fact311) (dec_false fact312) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_false fact331) (dec_false fact334) (dec_false fact337) (dec_false fact338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060972 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, ⟨fact339, fact310⟩, realises154⟩
-- 0011011000001100000110000000: sum(compact-franklin-rajagopalan, franklin-compact)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(Countable ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (Cardinal.mk ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.ScatteredSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (ZeroDimensionalSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), @OrderTopology ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)))) := ⟨fact341, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact363, fact365, fact347, fact366, fact367, fact368, fact369, fact370, fact374, fact377, fact378, fact379, fact380, fact381, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow ((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)) = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  Core.mk_realises 1585260 (dec_false fact341) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_true fact363) (dec_false fact365) (dec_false fact347) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_true fact370) (dec_false fact374) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1585260 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CompactFranklinRajagopalan) ⊕ (TopologyByExample.FranklinCompact.Space)), inferInstance, ⟨fact383, fact384⟩, realises155⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
