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
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.CoordinateCardinalities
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
import TopologyByExample.Theorems.SquareConeArcs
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))
private noncomputable abbrev sp1 := (TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)
private noncomputable abbrev sp2 := (TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)
private noncomputable abbrev sp3 := (ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)
private noncomputable abbrev sp4 := (TopologyByExample.DoubleArrow) × (OnePoint (ℕ))
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.ContinuumCube)
private theorem fact0 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact1 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact2 : ¬(Finite (sp3)) :=
  have _h4 : Nonempty (ℕ → Bool) := inferInstance
  have _h5 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact1 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3 : ¬(Countable (sp3)) :=
  have _h8 : Nonempty (ℕ → Bool) := inferInstance
  have _h9 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact0 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact5 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact6 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem fact7 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic0 _ _ fact6 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem fact8 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ fact5 fact7 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact138 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact10 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem fact11 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact12 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic10 _ _ _ _ fact10 fact11 fact7 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h3 := h3))
private theorem fact13 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic144 _ _ _ fact9 fact12 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact14 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem fact15 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h28 : Nonempty (ℕ → Bool) := inferInstance
  have _h29 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic97 _ _ _ fact16 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact18 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem fact19 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h32 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact18 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact20 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact21 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h35 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact20 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact22 : FirstCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact131 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact23 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem fact24 : FirstCountableTopology (sp3) :=
  propLogic144 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25 : FrechetUrysohnSpace (sp3) :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact26 : CompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact115 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact27 : T2Space (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact135 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact28 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact29 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact30 : SequentialSpace (sp3) :=
  propLogic157 _ _ _ _ _ _ _ _ _ fact26 fact27 fact22 fact29 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact31 : SecondCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact130 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact32 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact33 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact34 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact35 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic159 _ _ _ _ _ _ _ fact26 fact27 fact33 fact34 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact36 : TopologyByExample.RadialSpace (sp3) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact37 : SeqCompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact134 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact38 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact39 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact29 fact38 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact40 : SeqCompactSpace (sp3) :=
  propLogic144 _ _ _ fact37 fact39 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact41 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic7 _ _ _ fact37 fact1 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact42 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h76 : Nonempty (ℕ → Bool) := inferInstance
  have _h77 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic99 _ _ _ fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact43 : T2Space (sp3) :=
  propLogic144 _ _ _ fact27 fact11 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact43 fact40 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h84 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact15 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ _ fact11 fact14 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact47 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h89 : Nonempty (ℕ → Bool) := inferInstance
  have _h90 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic146 _ _ _ fact46 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact48 : ¬(CompletelyNormalSpace (sp3)) :=
  have _h93 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact14 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h98 : Nonempty (ℕ → Bool) := inferInstance
  have _h99 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic146 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic85 _ _ Shared02.fact119 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h104 : Nonempty (ℕ → Bool) := inferInstance
  have _h105 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact53 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem fact54 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact55 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic11 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact56 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h110 : Nonempty (ℕ → Bool) := inferInstance
  have _h111 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic97 _ _ _ fact55 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact57 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic23 _ _ _ fact37 fact1 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact58 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic19 _ _ _ fact27 fact57 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact59 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h118 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic71 _ _ fact58 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact60 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact118 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact61 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic24 _ _ _ _ fact60 fact27 fact41 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact62 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h125 : Nonempty (ℕ → Bool) := inferInstance
  have _h126 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic147 _ _ _ fact61 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h130 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h129 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact14 h130
  exact h129
private theorem fact64 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h131 : Nonempty (ℕ → Bool) := inferInstance
  have _h132 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic153 _ _ _ _ _ fact10 fact63 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact65 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact66 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h137 : Nonempty (ℕ → Bool) := inferInstance
  have _h138 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic97 _ _ _ fact65 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact67 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact68 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact69 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h143 : Nonempty (ℕ → Bool) := inferInstance
  have _h144 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic97 _ _ _ fact68 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact70 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h147 : Nonempty (ℕ → Bool) := inferInstance
  have _h148 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic97 _ _ _ fact67 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact71 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic91 _ _ Shared02.fact120 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact72 : ¬(PreconnectedSpace (sp3)) :=
  have _h153 : Nonempty (ℕ → Bool) := inferInstance
  have _h154 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact71 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact73 : CompactSpace (sp3) :=
  propLogic144 _ _ _ fact26 fact10 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact74 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
private theorem fact75 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
private theorem fact76 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact77 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact78 : ¬(Finite (sp2)) :=
  propLogic65 _ _ _ fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact79 : ¬(Countable (sp2)) :=
  propLogic65 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact80 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
private theorem fact81 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic32 _ _ fact80 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact82 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic65 _ _ _ fact81 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact83 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
private theorem fact84 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
private theorem fact85 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact86 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic13 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact87 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic16 _ _ _ fact83 fact86 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact88 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic67 _ _ _ fact87 Shared00.fact145 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact89 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
private theorem fact90 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact92 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic65 _ _ _ fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact93 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic67 _ _ _ fact83 Shared00.fact109 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact94 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
private theorem fact95 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic67 _ _ _ fact94 Shared00.fact115 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic25 _ _ _ _ fact74 fact84 fact81 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
private theorem fact97 : ¬(FirstCountableTopology (sp2)) :=
  propLogic65 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact98 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic41 _ _ _ _ fact74 fact84 fact75 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact99 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)))
private theorem fact100 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic65 _ _ _ fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact102 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ fact101 fact75 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact103 : ¬(SequentialSpace (sp2)) :=
  propLogic65 _ _ _ fact102 («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic40 _ _ fact80 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact105 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic65 _ _ _ fact104 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact106 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic65 _ _ _ fact98 («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : ¬(SeqCompactSpace (sp2)) :=
  propLogic65 _ _ _ fact75 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact108 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
private theorem fact109 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic58 _ _ _ fact108 fact77 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic74 _ _ _ fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic74 _ _ _ fact80 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact112 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic65 _ _ _ fact90 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact113 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact84 fact89 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact114 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic65 _ _ _ fact113 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact115 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic65 _ _ _ fact89 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact117 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic43 _ _ _ _ fact74 fact84 fact75 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact120 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
private theorem fact121 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact122 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact123 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact122 fact90 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic65 _ _ _ fact123 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact125 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
private theorem fact126 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact127 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact128 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic33 _ _ _ fact74 fact84 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact129 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact130 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact128 fact129 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact131 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact132 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ fact127 fact131 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact133 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic65 _ _ _ fact132 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact134 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic33 _ _ _ fact74 fact84 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact135 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact136 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic24 _ _ _ _ fact135 fact84 fact109 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)))
private theorem fact137 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic65 _ _ _ fact136 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h270 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h269 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) fact89 h270
  exact h269
private theorem fact139 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ fact74 Shared00.fact104 fact138 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact140 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic63 _ _ _ Shared00.fact122 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact141 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ fact94 fact91 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact142 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic65 _ _ _ fact141 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact143 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic19 _ _ _ fact83 fact91 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact144 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic65 _ _ _ fact143 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact145 : ¬(PreconnectedSpace (sp2)) :=
  have _h283 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h284 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact146 : CompactSpace (sp2) :=
  propLogic67 _ _ _ fact74 Shared00.fact104 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact147 : T2Space (sp2) :=
  propLogic67 _ _ _ fact84 Shared00.fact124 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact148 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact149 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem fact150 : T2Space ℕ :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem fact151 : T1Space ℕ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
private theorem fact152 : T1Space (OnePoint (ℕ)) :=
  propLogic140 _ _ fact151 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact153 : T1Space (sp4) :=
  propLogic144 _ _ _ Shared01.fact97 fact152 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact154 : CompactSpace (OnePoint (ℕ)) :=
  propLogic94 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact155 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact156 : T2Space (OnePoint (ℕ)) :=
  propLogic95 _ _ _ fact150 fact155 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact157 : Countable ℕ :=
  have h311 : Countable ℕ := inferInstance
  let : Countable ℕ := h311
  (by
    let X := ℕ
    let h_countable := h311
    exact (inferInstance))
private theorem fact158 : Countable (OnePoint (ℕ)) :=
  propLogic140 _ _ fact157 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact159 : ¬(Finite ℕ) :=
  have h315 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h315
  (by
    let X := ℕ
    let h_infinite := h315
    exact (Infinite.not_finite))
private theorem fact160 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic143 _ _ fact159 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact161 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic166 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact74 Shared01.fact92 Shared01.fact78 Shared01.fact80 fact154 fact156 fact158 fact160 («conditional_rule.product-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact162 : ¬(Finite (sp4)) :=
  propLogic19 _ _ _ fact153 fact161 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (sp4)))
private theorem fact163 : CompactSpace (sp4) :=
  propLogic144 _ _ _ Shared01.fact74 fact154 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact164 : T2Space (sp4) :=
  propLogic144 _ _ _ Shared01.fact92 fact156 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact165 : ¬(Countable (sp4)) :=
  propLogic43 _ _ _ _ fact163 fact164 fact161 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp4)))
private theorem fact166 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact167 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic0 _ _ fact166 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem fact168 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic140 _ _ fact167 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem fact169 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic144 _ _ _ Shared01.fact72 fact168 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))) (h1 := h1) (h2 := h2))
private theorem fact170 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact171 : SecondCountableTopology ℕ :=
  propLogic33 _ _ _ fact149 fact170 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
private theorem fact172 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem fact173 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic141 _ _ _ _ fact155 fact150 fact172 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem fact174 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic144 _ _ _ Shared01.fact113 fact173 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact175 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem fact176 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic102 _ _ _ fact175 fact155 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact177 : ZeroDimensionalSpace (sp4) :=
  propLogic144 _ _ _ Shared01.fact114 fact176 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact178 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic167 _ _ _ _ _ fact163 fact164 fact177 fact161 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (sp4)))
private theorem fact179 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic140 _ _ fact170 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact180 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic144 _ _ _ Shared01.fact78 fact179 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact181 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h360 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h359 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic168 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact157 fact148 h360
    exact h359
private theorem fact183 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact184 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic140 _ _ fact183 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h365 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h358 : FirstCountableTopology (OnePoint (ℕ)) := propLogic78 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact182 fact184 h365
    exact h358
private theorem fact186 : FirstCountableTopology (sp4) :=
  propLogic144 _ _ _ Shared01.fact88 fact185 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact187 : FrechetUrysohnSpace (sp4) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)))
private theorem fact188 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem fact189 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic169 _ _ _ _ fact150 fact155 fact188 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact190 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact154 fact156 fact189 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem fact191 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem fact192 : SequentialSpace (sp4) :=
  propLogic157 _ _ _ _ _ _ _ _ _ Shared01.fact74 Shared01.fact92 Shared01.fact88 fact191 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact193 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem fact194 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic140 _ _ fact193 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem fact195 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
private theorem fact196 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic159 _ _ _ _ _ _ _ Shared01.fact74 Shared01.fact92 Shared01.fact85 fact195 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact197 : TopologyByExample.RadialSpace (sp4) :=
  propLogic1 _ _ fact187 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact198 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
private theorem fact199 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ fact198 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem fact200 : SeqCompactSpace (sp4) :=
  propLogic144 _ _ _ Shared01.fact112 fact199 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact201 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic7 _ _ _ fact200 fact162 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (sp4)) (h2 := h2))
private theorem fact202 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic2 _ _ _ fact164 fact200 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact203 : NormalSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ _ _ fact150 fact155 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact204 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic21 _ _ _ _ fact158 fact152 fact203 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem fact205 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact158 fact185 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact206 : PerfectlyNormalSpace (sp4) :=
  propLogic170 _ _ _ _ _ _ _ _ Shared01.fact74 Shared01.fact92 Shared01.fact107 fact154 fact156 fact204 fact205 («conditional_rule.product-compact-perfectly-normal-second-countable-second» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact207 : LindelofSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact158 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (OnePoint (ℕ))))
private theorem fact208 : LindelofSpace (sp4) :=
  propLogic171 _ _ _ _ _ Shared01.fact74 fact207 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact209 : HereditarilyLindelofSpace (sp4) :=
  propLogic13 _ _ _ fact208 fact206 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp4)))
private theorem fact210 : RegularSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ _ _ fact150 fact155 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact211 : RegularSpace (sp4) :=
  propLogic144 _ _ _ Shared01.fact110 fact210 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact212 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic33 _ _ _ fact209 fact211 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp4)))
private theorem fact213 : CompletelyNormalSpace (sp4) :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact214 : TopologyByExample.HereditarilySeparableSpace (sp4) :=
  propLogic172 _ _ _ _ _ Shared01.fact84 fact205 («conditional_rule.product-hereditarily-separable-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact215 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic30 _ _ _ _ _ fact163 fact164 fact186 fact165 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp4)))
private theorem fact216 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic6 _ _ _ _ _ fact163 fact164 fact162 fact202 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (sp4)) (h4 := h4))
private theorem fact217 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic4 _ _ fact216 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp4)))
private theorem fact218 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic5 _ _ _ fact213 fact178 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (sp4)))
private theorem fact219 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic5 _ _ _ fact181 fact178 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp4)) (h2 := h2))
private theorem fact220 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic19 _ _ _ fact180 fact178 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp4)))
private theorem fact221 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact222 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic140 _ _ fact221 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact223 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact222 fact152 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact224 : TotallyDisconnectedSpace (sp4) :=
  propLogic144 _ _ _ Shared01.fact104 fact223 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact225 : ¬(Subsingleton TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ Shared01.fact93 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DoubleArrow)))
private theorem fact226 : ¬(CompactSpace ℕ) :=
  propLogic55 _ _ _ fact148 fact159 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem fact227 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic80 _ _ fact226 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact228 : ¬(Subsingleton (OnePoint (ℕ))) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact229 : ¬(TopologyByExample.BiconnectedSpace (sp4)) :=
  propLogic173 _ _ _ fact225 fact228 («conditional_rule.biconnected-product-has-subsingleton-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact230 : ¬(Subsingleton (sp4)) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp4)))
private theorem fact231 : ¬(PreconnectedSpace (sp4)) :=
  propLogic19 _ _ _ fact224 fact230 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (sp4)))
private theorem fact232 : ¬(Finite (sp5)) :=
  have _h458 : Nonempty (ℕ → Bool) := inferInstance
  have _h459 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact1 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact233 : ¬(Countable (sp5)) :=
  have _h462 : Nonempty (ℕ → Bool) := inferInstance
  have _h463 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact0 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact234 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h466 : Nonempty (ℕ → Bool) := inferInstance
  have _h467 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic97 _ _ _ fact81 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact235 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic144 _ _ _ fact9 fact87 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact236 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h472 : Nonempty (ℕ → Bool) := inferInstance
  have _h473 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic97 _ _ _ fact91 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact237 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact133 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact238 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic144 _ _ _ fact237 fact83 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact239 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact240 : ¬(FirstCountableTopology (sp5)) :=
  have _h482 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact96 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact241 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h486 : Nonempty (ℕ → Bool) := inferInstance
  have _h487 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic146 _ _ _ fact98 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact242 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact243 : ¬(SequentialSpace (sp5)) :=
  have _h491 : Nonempty (ℕ → Bool) := inferInstance
  have _h492 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic146 _ _ _ fact102 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact244 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h495 : Nonempty (ℕ → Bool) := inferInstance
  have _h496 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic146 _ _ _ fact104 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact245 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h500 : Nonempty (ℕ → Bool) := inferInstance
  have _h501 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic174 _ _ _ fact80 («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact246 : T2Space (sp5) :=
  propLogic144 _ _ _ fact27 fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact247 : ¬(SeqCompactSpace (sp5)) :=
  propLogic42 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact248 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h507 : Nonempty (ℕ → Bool) := inferInstance
  have _h508 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic99 _ _ _ fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact249 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h511 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact90 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact250 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h514 : Nonempty (ℕ → Bool) := inferInstance
  have _h515 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic146 _ _ _ fact113 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact251 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h518 : Nonempty (ℕ → Bool) := inferInstance
  propLogic71 _ _ fact89 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact252 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h521 : Nonempty (ℕ → Bool) := inferInstance
  have _h522 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic146 _ _ _ fact116 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact253 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h525 : Nonempty (ℕ → Bool) := inferInstance
  have _h526 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h529 : Nonempty (ℕ → Bool) := inferInstance
  have _h530 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic97 _ _ _ fact123 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact255 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h533 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic71 _ _ fact58 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact256 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h536 : Nonempty (ℕ → Bool) := inferInstance
  have _h537 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic147 _ _ _ fact61 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact257 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h540 : Nonempty (ℕ → Bool) := inferInstance
  have _h541 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic153 _ _ _ _ _ fact74 fact138 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact258 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact126 (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
private theorem fact259 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic144 _ _ _ fact258 fact108 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact260 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h548 : Nonempty (ℕ → Bool) := inferInstance
  have _h549 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic97 _ _ _ fact141 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact261 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h552 : Nonempty (ℕ → Bool) := inferInstance
  have _h553 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic97 _ _ _ fact143 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact262 : ¬(PreconnectedSpace (sp5)) :=
  have _h556 : Nonempty (ℕ → Bool) := inferInstance
  have _h557 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact71 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact263 : CompactSpace (sp5) :=
  propLogic144 _ _ _ fact26 fact74 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact264 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic175 _ _ _ _ _ fact154 fact156 fact189 fact222 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact265 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic16 _ _ _ fact264 fact184 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h566 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h565 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic1 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) fact182 h566
    exact h565
private theorem fact267 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic7 _ _ _ fact199 fact160 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h573 : (DiscreteTopology ℕ) → (Countable ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * - 
      let X : Type _ := ℕ
      intro h1 h2
      let : DiscreteTopology ℕ := h1
      let : Countable ℕ := h2
      exact («conditional_rule.discrete-countable-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h572 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic16 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact148 fact157 h573
    exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h574 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * - 
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h571 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact268 h574
    exact h571
private theorem fact270 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic101 _ _ _ _ fact269 fact150 fact155 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact271 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic14 _ _ fact270 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint (ℕ))))
private theorem fact272 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) :=
  propLogic23 _ _ _ fact199 fact160 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (ℕ))))
private theorem fact273 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic19 _ _ _ fact156 fact272 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (ℕ))))
private theorem fact274 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic152 _ _ _ _ fact150 fact155 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact275 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic24 _ _ _ _ fact274 fact156 fact267 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))))
private theorem fact276 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic33 _ _ _ fact154 fact265 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem fact277 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact278 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic19 _ _ _ fact223 fact227 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact279 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact280 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact281 : ¬(Finite (sp0)) :=
  have _h596 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h597 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact280 («conditional_rule.product-finite» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact282 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact283 : ¬(Countable (sp0)) :=
  have _h602 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h603 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact282 («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact284 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic81 _ _ Shared03.fact150 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact285 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic13 _ _ _ fact7 fact284 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) (h1 := h1) (h2 := h2))
private theorem fact286 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic81 _ _ Shared03.fact182 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact287 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic13 _ _ _ fact12 fact286 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact288 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h614 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h615 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact16 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact289 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h618 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic71 _ _ fact18 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact290 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h621 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic71 _ _ fact20 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact291 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic91 _ _ Shared03.fact174 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact292 : ¬(FirstCountableTopology (sp0)) :=
  have _h626 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic71 _ _ fact291 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact293 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic80 _ _ Shared03.fact181 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact294 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h632 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h633 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic64 _ _ _ fact293 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact295 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic4 _ _ fact294 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact296 : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic81 _ _ Shared03.fact168 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact297 : SequentialSpace (sp0) :=
  propLogic66 _ _ _ _ _ _ _ _ _ fact10 fact11 fact23 fact296 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact298 : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic162 _ _ _ _ Shared03.fact151 Shared03.fact154 Shared03.fact169 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact299 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic68 _ _ _ _ _ _ _ fact10 fact11 fact34 fact298 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact300 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic81 _ _ Shared03.fact175 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact301 : SeqCompactSpace (sp0) :=
  propLogic13 _ _ _ fact39 fact300 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact302 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact303 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact304 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic15 _ _ _ fact29 fact303 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact305 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic29 _ _ _ fact302 fact304 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact306 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h657 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h658 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic74 _ _ _ fact305 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact307 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ Shared03.fact154 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact308 : T2Space (sp0) :=
  propLogic13 _ _ _ fact11 fact307 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact309 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic2 _ _ _ fact308 fact301 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact310 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h667 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic71 _ _ fact15 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact311 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h670 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h671 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic75 _ _ _ fact46 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact312 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h674 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic71 _ _ fact14 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact313 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h677 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h678 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic75 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact314 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic50 _ _ _ _ fact314 fact11 fact55 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h685 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h686 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact315 («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h689 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h690 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact55 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact318 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
private theorem fact319 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact320 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact321 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact322 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic5 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact323 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h701 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic71 _ _ fact322 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact324 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic14 _ _ fact7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact325 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic6 _ _ _ _ _ fact10 fact11 fact280 fact324 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4))
private theorem fact326 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h708 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h709 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic75 _ _ _ fact325 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact327 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h712 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h713 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic76 _ _ _ _ _ fact10 fact63 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact328 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h716 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h717 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact65 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact329 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h720 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h721 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact68 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact330 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h724 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h725 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact67 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact331 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic94 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact332 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ fact331 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact333 : PreconnectedSpace (sp0) :=
  propLogic13 _ _ _ fact320 fact332 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact334 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  have _h735 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic1 _ _ Shared03.fact151 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact335 : CompactSpace (sp0) :=
  propLogic13 _ _ _ fact10 fact334 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact336 : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact337 : ¬(Finite (sp1)) :=
  have _h741 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h742 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact77 («conditional_rule.product-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact338 : ¬(Countable (sp1)) :=
  have _h745 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h746 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact76 («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact339 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h749 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h750 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact81 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact340 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic13 _ _ _ fact87 Shared00.fact145 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact341 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h755 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h756 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact91 («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact342 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic13 _ _ _ fact83 Shared00.fact109 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact343 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp1)))
private theorem fact344 : ¬(FirstCountableTopology (sp1)) :=
  have _h763 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact345 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h767 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h768 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ fact98 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact346 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic4 _ _ fact345 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact347 : ¬(SequentialSpace (sp1)) :=
  have _h772 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h773 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ fact102 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact348 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h776 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h777 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ fact104 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact349 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h781 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h782 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic127 _ _ _ fact80 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact350 : T2Space (sp1) :=
  propLogic13 _ _ _ fact84 Shared00.fact124 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact351 : ¬(SeqCompactSpace (sp1)) :=
  propLogic42 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact352 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h788 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h789 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic74 _ _ _ fact109 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact353 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h792 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ _ fact90 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact354 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h795 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h796 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ fact113 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact355 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h799 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ _ fact89 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact356 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h802 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h803 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ fact116 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h806 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h807 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact118 («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h810 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h811 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact123 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact359 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h814 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ _ fact132 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact360 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h817 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h818 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic75 _ _ _ fact136 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact361 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h821 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h822 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic76 _ _ _ _ _ fact74 fact138 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact362 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h825 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h826 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ Shared00.fact122 («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact363 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h829 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h830 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact141 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact364 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h833 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h834 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact143 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact365 : PreconnectedSpace (sp1) :=
  propLogic13 _ _ _ fact127 Shared00.fact107 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact366 : CompactSpace (sp1) :=
  propLogic13 _ _ _ fact74 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact367 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem fact368 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem fact369 : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact370 : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic43 _ _ _ _ fact367 fact368 fact369 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact371 : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact372 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact373 : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogic12 _ _ _ _ fact367 fact368 fact372 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact374 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic10 _ _ _ _ fact367 fact368 fact373 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h3 := h3))
private theorem fact375 : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem fact376 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact377 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic11 _ _ _ fact367 fact376 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact378 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact379 : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact372 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact380 : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact381 : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact380 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact382 : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact383 : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact384 : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic16 _ _ _ fact380 fact383 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact385 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ _ fact384 fact371 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact386 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem fact387 : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic13 _ _ _ fact386 fact368 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact388 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic14 _ _ fact387 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact389 : SigmaCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact390 : LindelofSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact391 : ¬(HereditarilyLindelofSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact392 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic15 _ _ _ fact390 fact391 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact393 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact394 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic30 _ _ _ _ _ fact367 fact368 fact372 fact370 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact395 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem fact396 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact397 : ¬(IndiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact398 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic11 _ _ _ fact395 fact397 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact399 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic5 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact400 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic6 _ _ _ _ _ fact367 fact368 fact371 fact388 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h4 := h4))
private theorem fact401 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact402 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
-- 0011000111111100000000000000: product(cantor-set, cone-lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) := ⟨fact2, fact3, fact8, fact13, fact17, fact19, fact21, fact24, fact25, fact30, fact35, fact36, fact40, fact42, fact44, fact45, fact47, fact48, fact50, fact52, fact56, fact59, fact62, fact64, fact66, fact69, fact70, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false fact2) (dec_false fact3) (dec_true fact8) (dec_true fact13) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_true fact24) (dec_true fact25) (dec_true fact30) (dec_true fact35) (dec_true fact36) (dec_true fact40) (dec_true fact42) (dec_false fact44) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact56) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_false fact66) (dec_false fact69) (dec_false fact70) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), inferInstance, ⟨fact73, fact43⟩, realises13⟩
-- 0001011000000110000000000000: sum(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact78, fact79, fact82, fact88, fact92, fact93, fact95, fact97, fact100, fact103, fact105, fact106, fact107, fact110, fact111, fact112, fact114, fact115, fact117, fact119, fact124, fact133, fact137, fact139, fact140, fact142, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact78) (dec_false fact79) (dec_false fact82) (dec_true fact88) (dec_false fact92) (dec_true fact93) (dec_true fact95) (dec_false fact97) (dec_false fact100) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact124) (dec_false fact133) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact146, fact147⟩, realises21⟩
-- 0011011111111101111010000000: product(double-arrow, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), @OrderTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) := ⟨fact162, fact165, fact169, fact174, fact178, fact180, fact181, fact186, fact187, fact192, fact196, fact197, fact200, fact201, fact202, fact206, fact212, fact213, fact214, fact215, fact177, fact217, fact216, fact161, fact218, fact219, fact220, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  Core.mk_realises 1556460 (dec_false fact162) (dec_false fact165) (dec_true fact169) (dec_true fact174) (dec_false fact178) (dec_true fact180) (dec_true fact181) (dec_true fact186) (dec_true fact187) (dec_true fact192) (dec_true fact196) (dec_true fact197) (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_true fact206) (dec_true fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_true fact177) (dec_false fact217) (dec_false fact216) (dec_false fact161) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), inferInstance, ⟨fact163, fact164⟩, realises59⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact232, fact233, fact234, fact235, fact236, fact238, fact239, fact240, fact242, fact243, fact244, fact241, fact247, fact248, fact245, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_true fact238) (dec_true fact239) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact241) (dec_false fact247) (dec_true fact248) (dec_true fact245) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact263, fact246⟩, realises94⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact160, fact158, fact168, fact173, fact265, fact179, fact184, fact185, fact190, fact191, fact195, fact266, fact199, fact267, fact271, fact204, fact189, fact270, fact194, fact222, fact176, fact273, fact275, fact182, fact276, fact264, fact277, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact160) (dec_true fact158) (dec_true fact168) (dec_true fact173) (dec_true fact265) (dec_true fact179) (dec_true fact184) (dec_true fact185) (dec_true fact190) (dec_true fact191) (dec_true fact195) (dec_true fact266) (dec_true fact199) (dec_true fact267) (dec_false fact271) (dec_true fact204) (dec_true fact189) (dec_true fact270) (dec_true fact194) (dec_true fact222) (dec_true fact176) (dec_false fact273) (dec_false fact275) (dec_true fact182) (dec_true fact276) (dec_true fact264) (dec_true fact277) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact154, fact156⟩, realises128⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact281, fact283, fact285, fact287, fact288, fact289, fact290, fact292, fact295, fact297, fact299, fact294, fact301, fact306, fact309, fact310, fact311, fact312, fact313, fact316, fact317, fact323, fact326, fact327, fact328, fact329, fact330, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact281) (dec_false fact283) (dec_true fact285) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_false fact295) (dec_true fact297) (dec_true fact299) (dec_false fact294) (dec_true fact301) (dec_true fact306) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact316) (dec_false fact317) (dec_false fact323) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact335, fact308⟩, realises135⟩
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact280, fact282, fact7, fact12, fact16, fact18, fact20, fact23, fact28, fact29, fact34, fact336, fact39, fact305, fact324, fact15, fact46, fact14, fact49, fact315, fact55, fact322, fact325, fact63, fact65, fact68, fact67, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact280) (dec_false fact282) (dec_true fact7) (dec_true fact12) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_true fact23) (dec_true fact28) (dec_true fact29) (dec_true fact34) (dec_true fact336) (dec_true fact39) (dec_true fact305) (dec_false fact324) (dec_false fact15) (dec_false fact46) (dec_false fact14) (dec_false fact49) (dec_false fact315) (dec_false fact55) (dec_false fact322) (dec_false fact325) (dec_false fact63) (dec_false fact65) (dec_false fact68) (dec_false fact67) (dec_true fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact10, fact11⟩, realises143⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact346, fact347, fact348, fact345, fact351, fact352, fact349, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact345) (dec_false fact351) (dec_true fact352) (dec_true fact349) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact366, fact350⟩, realises151⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨Shared01.fact56, Shared01.fact45, Shared01.fact33, Shared01.fact43, Shared01.fact66, Shared01.fact63, Shared01.fact47, Shared01.fact46, Shared01.fact58, Shared01.fact57, Shared01.fact48, Shared01.fact62, Shared01.fact69, Shared01.fact52, Shared01.fact42, Shared01.fact67, Shared01.fact61, Shared01.fact37, Shared01.fact64, Shared01.fact68, Shared01.fact70, Shared01.fact54, Shared01.fact55, Shared01.fact36, Shared01.fact50, Shared01.fact51, Shared01.fact44, Shared01.fact41⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false Shared01.fact56) (dec_false Shared01.fact45) (dec_false Shared01.fact33) (dec_true Shared01.fact43) (dec_false Shared01.fact66) (dec_false Shared01.fact63) (dec_false Shared01.fact47) (dec_false Shared01.fact46) (dec_false Shared01.fact58) (dec_false Shared01.fact57) (dec_false Shared01.fact48) (dec_true Shared01.fact62) (dec_true Shared01.fact69) (dec_true Shared01.fact52) (dec_false Shared01.fact42) (dec_false Shared01.fact67) (dec_false Shared01.fact61) (dec_true Shared01.fact37) (dec_false Shared01.fact64) (dec_false Shared01.fact68) (dec_false Shared01.fact70) (dec_false Shared01.fact54) (dec_false Shared01.fact55) (dec_true Shared01.fact36) (dec_false Shared01.fact50) (dec_false Shared01.fact51) (dec_false Shared01.fact44) (dec_true Shared01.fact41)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨Shared01.fact35, Shared01.fact38⟩, realises162⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨fact77, fact76, fact81, fact87, fact91, fact83, fact94, fact96, fact99, fact102, fact104, fact98, fact75, fact109, fact80, fact90, fact113, fact89, fact116, fact118, fact123, fact132, fact136, fact138, fact108, fact141, fact143, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false fact77) (dec_false fact76) (dec_false fact81) (dec_true fact87) (dec_false fact91) (dec_true fact83) (dec_true fact94) (dec_false fact96) (dec_false fact99) (dec_false fact102) (dec_false fact104) (dec_false fact98) (dec_false fact75) (dec_true fact109) (dec_true fact80) (dec_false fact90) (dec_false fact113) (dec_false fact89) (dec_false fact116) (dec_false fact118) (dec_false fact123) (dec_false fact132) (dec_false fact136) (dec_false fact138) (dec_true fact108) (dec_false fact141) (dec_false fact143) (dec_true fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨fact74, fact84⟩, realises166⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact371, fact370, fact373, fact374, fact377, fact378, fact375, fact372, fact379, fact380, fact381, fact382, fact384, fact385, fact388, fact392, fact386, fact387, fact393, fact394, fact398, fact399, fact400, fact369, fact376, fact401, fact402, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact371) (dec_false fact370) (dec_true fact373) (dec_true fact374) (dec_false fact377) (dec_false fact378) (dec_false fact375) (dec_true fact372) (dec_true fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact384) (dec_true fact385) (dec_false fact388) (dec_false fact392) (dec_true fact386) (dec_true fact387) (dec_false fact393) (dec_false fact394) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact369) (dec_false fact376) (dec_true fact401) (dec_true fact402) (dec_true fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨fact367, fact368⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
