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
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
import TopologyByExample.Spaces.PowerCardinalities
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private noncomputable abbrev sp3 := (TopologyByExample.ConcentricCircles) × (Circle × Circle)
private noncomputable abbrev sp4 := (ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)
private noncomputable abbrev sp5 := (ℕ → Bool) × (TopologyByExample.ContinuumCube)
private theorem fact0 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact1 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact2 : ¬(Finite (sp4)) :=
  have _h4 : Nonempty (ℕ → Bool) := inferInstance
  have _h5 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic89 _ _ _ fact1 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3 : ¬(Countable (sp4)) :=
  have _h8 : Nonempty (ℕ → Bool) := inferInstance
  have _h9 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic89 _ _ _ fact0 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact5 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact6 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem fact7 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic1 _ _ fact6 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem fact8 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic140 _ _ _ fact5 fact7 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared02.fact136 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact10 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem fact11 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact12 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic20 _ _ _ _ fact10 fact11 fact7 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h3 := h3))
private theorem fact13 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic140 _ _ _ fact9 fact12 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact14 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem fact15 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact15 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact17 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h28 : Nonempty (ℕ → Bool) := inferInstance
  have _h29 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic94 _ _ _ fact16 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact18 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem fact19 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h32 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact18 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact20 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact21 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h35 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact20 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact22 : FirstCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact126 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact23 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem fact24 : FirstCountableTopology (sp4) :=
  propLogic140 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25 : FrechetUrysohnSpace (sp4) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)))
private theorem fact26 : CompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact112 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact27 : T2Space (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact132 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact28 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact23 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact29 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact30 : SequentialSpace (sp4) :=
  propLogic156 _ _ _ _ _ _ _ _ _ fact26 fact27 fact22 fact29 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact31 : SecondCountableTopology (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact125 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact32 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact33 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact34 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact35 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic157 _ _ _ _ _ _ _ fact26 fact27 fact33 fact34 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact36 : TopologyByExample.RadialSpace (sp4) :=
  propLogic7 _ _ fact25 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact37 : SeqCompactSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact130 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact38 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact39 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact29 fact38 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact40 : SeqCompactSpace (sp4) :=
  propLogic140 _ _ _ fact37 fact39 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact41 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic45 _ _ _ fact37 fact1 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact42 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h76 : Nonempty (ℕ → Bool) := inferInstance
  have _h77 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic96 _ _ _ fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact43 : T2Space (sp4) :=
  propLogic140 _ _ _ fact27 fact11 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact44 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic41 _ _ _ fact43 fact40 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact45 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h84 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact15 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact46 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ _ fact11 fact14 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact47 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h89 : Nonempty (ℕ → Bool) := inferInstance
  have _h90 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic142 _ _ _ fact46 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact48 : ¬(CompletelyNormalSpace (sp4)) :=
  have _h93 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact14 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact49 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact50 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h98 : Nonempty (ℕ → Bool) := inferInstance
  have _h99 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic142 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact51 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic82 _ _ Shared02.fact116 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact52 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h104 : Nonempty (ℕ → Bool) := inferInstance
  have _h105 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic89 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact53 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem fact54 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact55 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic16 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact56 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h110 : Nonempty (ℕ → Bool) := inferInstance
  have _h111 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic94 _ _ _ fact55 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact57 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic44 _ _ _ fact37 fact1 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact58 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact27 fact57 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact59 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h118 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic69 _ _ fact58 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact60 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact115 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact61 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact60 fact27 fact41 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact62 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h125 : Nonempty (ℕ → Bool) := inferInstance
  have _h126 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic143 _ _ _ fact61 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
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
  have h129 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact14 h130
  exact h129
private theorem fact64 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h131 : Nonempty (ℕ → Bool) := inferInstance
  have _h132 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic149 _ _ _ _ _ fact10 fact63 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact65 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact66 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h137 : Nonempty (ℕ → Bool) := inferInstance
  have _h138 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic94 _ _ _ fact65 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact67 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact68 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact69 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h143 : Nonempty (ℕ → Bool) := inferInstance
  have _h144 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic94 _ _ _ fact68 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact70 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h147 : Nonempty (ℕ → Bool) := inferInstance
  have _h148 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic94 _ _ _ fact67 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact71 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic88 _ _ Shared02.fact117 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact72 : ¬(PreconnectedSpace (sp4)) :=
  have _h153 : Nonempty (ℕ → Bool) := inferInstance
  have _h154 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic89 _ _ _ fact71 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact73 : CompactSpace (sp4) :=
  propLogic140 _ _ _ fact26 fact10 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact74 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
private theorem fact75 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
private theorem fact76 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact77 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact78 : ¬(Finite (sp2)) :=
  propLogic63 _ _ _ fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact79 : ¬(Countable (sp2)) :=
  propLogic63 _ _ _ fact76 («conditional_rule.sum-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact80 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
private theorem fact81 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic32 _ _ fact80 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact82 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ fact81 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact83 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
private theorem fact84 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
private theorem fact85 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact86 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic18 _ _ _ fact84 fact85 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact87 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic15 _ _ _ fact83 fact86 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact88 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic65 _ _ _ fact87 Shared00.fact108 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact89 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
private theorem fact90 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact92 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic63 _ _ _ fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact93 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic65 _ _ _ fact83 Shared00.fact72 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact94 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
private theorem fact95 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic65 _ _ _ fact94 Shared00.fact78 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ _ fact74 fact84 fact81 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
private theorem fact97 : ¬(FirstCountableTopology (sp2)) :=
  propLogic63 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact98 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic35 _ _ _ _ fact74 fact84 fact75 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact99 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact98 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)))
private theorem fact100 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic63 _ _ _ fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact102 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ _ fact101 fact75 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact103 : ¬(SequentialSpace (sp2)) :=
  propLogic63 _ _ _ fact102 («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ fact80 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact105 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic63 _ _ _ fact104 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact106 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic63 _ _ _ fact98 («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact107 : ¬(SeqCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact75 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact108 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
private theorem fact109 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic38 _ _ _ fact108 fact77 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic72 _ _ _ fact109 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact111 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic72 _ _ _ fact80 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact112 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic63 _ _ _ fact90 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact113 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ _ fact84 fact89 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact114 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic63 _ _ _ fact113 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact115 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic63 _ _ _ fact89 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact117 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic63 _ _ _ fact116 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ _ fact74 fact84 fact75 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact119 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic63 _ _ _ fact118 («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact120 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
private theorem fact121 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact122 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact123 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact122 fact90 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic63 _ _ _ fact123 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact125 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
private theorem fact126 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact127 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact128 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact74 fact84 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact129 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact130 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ fact128 fact129 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact131 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact130 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact132 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ _ fact127 fact131 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact133 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic63 _ _ _ fact132 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact134 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact74 fact84 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact135 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact136 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ _ fact135 fact84 fact109 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)))
private theorem fact137 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic63 _ _ _ fact136 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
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
  have h269 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) fact89 h270
  exact h269
private theorem fact139 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic86 _ _ _ _ _ fact74 Shared00.fact67 fact138 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact140 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic61 _ _ _ Shared00.fact85 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact141 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ _ fact94 fact91 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact142 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact141 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact143 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact83 fact91 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact144 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic63 _ _ _ fact143 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact145 : ¬(PreconnectedSpace (sp2)) :=
  have _h283 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h284 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact146 : CompactSpace (sp2) :=
  propLogic65 _ _ _ fact74 Shared00.fact67 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact147 : T2Space (sp2) :=
  propLogic65 _ _ _ fact84 Shared00.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact148 : ¬(Finite (sp5)) :=
  have _h291 : Nonempty (ℕ → Bool) := inferInstance
  have _h292 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ fact1 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact149 : ¬(Countable (sp5)) :=
  have _h295 : Nonempty (ℕ → Bool) := inferInstance
  have _h296 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ fact0 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact150 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h299 : Nonempty (ℕ → Bool) := inferInstance
  have _h300 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic94 _ _ _ fact81 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact151 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic140 _ _ _ fact9 fact87 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact152 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h305 : Nonempty (ℕ → Bool) := inferInstance
  have _h306 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic94 _ _ _ fact91 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact153 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic78 _ _ Shared02.fact129 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact154 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic140 _ _ _ fact153 fact83 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact155 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact156 : ¬(FirstCountableTopology (sp5)) :=
  have _h315 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact96 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact157 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h319 : Nonempty (ℕ → Bool) := inferInstance
  have _h320 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic142 _ _ _ fact98 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact158 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic12 _ _ fact157 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact159 : ¬(SequentialSpace (sp5)) :=
  have _h324 : Nonempty (ℕ → Bool) := inferInstance
  have _h325 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic142 _ _ _ fact102 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact160 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h328 : Nonempty (ℕ → Bool) := inferInstance
  have _h329 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic142 _ _ _ fact104 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact161 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h333 : Nonempty (ℕ → Bool) := inferInstance
  have _h334 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic158 _ _ _ fact80 («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact162 : T2Space (sp5) :=
  propLogic140 _ _ _ fact27 fact84 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact163 : ¬(SeqCompactSpace (sp5)) :=
  propLogic51 _ _ _ fact161 fact162 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact164 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h340 : Nonempty (ℕ → Bool) := inferInstance
  have _h341 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic96 _ _ _ fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact165 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h344 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact90 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact166 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h347 : Nonempty (ℕ → Bool) := inferInstance
  have _h348 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic142 _ _ _ fact113 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact167 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h351 : Nonempty (ℕ → Bool) := inferInstance
  propLogic69 _ _ fact89 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact168 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h354 : Nonempty (ℕ → Bool) := inferInstance
  have _h355 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic142 _ _ _ fact116 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact169 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h358 : Nonempty (ℕ → Bool) := inferInstance
  have _h359 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ fact51 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h362 : Nonempty (ℕ → Bool) := inferInstance
  have _h363 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic94 _ _ _ fact123 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact171 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h366 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic69 _ _ fact58 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact172 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h369 : Nonempty (ℕ → Bool) := inferInstance
  have _h370 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic143 _ _ _ fact61 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact173 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h373 : Nonempty (ℕ → Bool) := inferInstance
  have _h374 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic149 _ _ _ _ _ fact74 fact138 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact174 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic7 _ _ Shared02.fact122 (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
private theorem fact175 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic140 _ _ _ fact174 fact108 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact176 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h381 : Nonempty (ℕ → Bool) := inferInstance
  have _h382 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic94 _ _ _ fact141 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact177 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h385 : Nonempty (ℕ → Bool) := inferInstance
  have _h386 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic94 _ _ _ fact143 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact178 : ¬(PreconnectedSpace (sp5)) :=
  have _h389 : Nonempty (ℕ → Bool) := inferInstance
  have _h390 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic89 _ _ _ fact71 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact179 : CompactSpace (sp5) :=
  propLogic140 _ _ _ fact26 fact74 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact180 : ¬(Finite (sp3)) :=
  have _h395 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h397 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h397
  have h398 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h398
  have _h396 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact67 («conditional_rule.product-finite» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact181 : ¬(Countable (sp3)) :=
  have _h401 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h403 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h403
  have h404 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h404
  have _h402 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact53 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact182 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic144 _ _ Shared01.fact5 Shared01.fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
private theorem fact183 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic140 _ _ _ Shared01.fact44 fact182 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact184 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact41 Shared01.fact41 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact185 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic140 _ _ _ Shared01.fact80 fact184 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact186 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h415 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h417 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h417
  have h418 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h418
  have _h416 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact73 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact187 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have h422 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h422
  have h423 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h423
  have _h421 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared01.fact69 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact188 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h427 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h427
  have h428 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h428
  have _h426 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared01.fact54 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact189 : FirstCountableTopology (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact4 Shared01.fact4 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact190 : FirstCountableTopology (sp3) :=
  propLogic140 _ _ _ Shared01.fact55 fact189 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact191 : FrechetUrysohnSpace (sp3) :=
  propLogic7 _ _ fact190 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact192 : SequentialSpace (Circle × Circle) :=
  propLogic159 _ _ _ _ _ Shared01.fact1 Shared01.fact3 Shared01.fact4 Shared01.fact38 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact193 : SequentialSpace (sp3) :=
  propLogic156 _ _ _ _ _ _ _ _ _ Shared01.fact45 Shared01.fact46 Shared01.fact55 fact192 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact194 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic160 _ _ _ _ Shared01.fact1 Shared01.fact3 Shared01.fact25 Shared01.fact25 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
private theorem fact195 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic157 _ _ _ _ _ _ _ Shared01.fact45 Shared01.fact46 Shared01.fact58 fact194 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact196 : TopologyByExample.RadialSpace (sp3) :=
  propLogic7 _ _ fact191 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact197 : SeqCompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact39 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact198 : SeqCompactSpace (sp3) :=
  propLogic140 _ _ _ Shared01.fact77 fact197 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact199 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h451 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h453 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h453
  have h454 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h454
  have _h452 : Nonempty (Circle × Circle) := inferInstance
  propLogic96 _ _ _ Shared01.fact65 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact200 : T2Space (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact3 Shared01.fact3 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact201 : T2Space (sp3) :=
  propLogic140 _ _ _ Shared01.fact46 fact200 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact202 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic41 _ _ _ fact201 fact198 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact203 : ¬(PerfectlyNormalSpace (sp3)) :=
  have h464 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h464
  have h465 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h465
  have _h463 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared01.fact74 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact204 : T1Space (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact40 Shared01.fact40 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact205 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h472 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic77 _ _ Shared01.fact26 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact206 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic161 _ _ _ _ _ _ _ _ _ Shared01.fact74 fact204 fact189 fact205 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact207 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic4 _ _ _ fact201 fact206 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact208 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h477 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h479 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h479
  have h480 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h480
  have _h478 : Nonempty (Circle × Circle) := inferInstance
  propLogic143 _ _ _ Shared01.fact70 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact209 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h483 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h485 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h485
  have h486 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h486
  have _h484 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact76 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact210 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h489 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h491 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h491
  have h492 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h492
  have _h490 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact81 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact211 : ¬(ExtremallyDisconnected (sp3)) :=
  have h496 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h496
  have h497 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h497
  have _h495 : Nonempty (Circle × Circle) := inferInstance
  propLogic69 _ _ Shared01.fact63 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact212 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h500 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h502 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h502
  have h503 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h503
  have _h501 : Nonempty (Circle × Circle) := inferInstance
  propLogic143 _ _ _ Shared01.fact66 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact213 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h506 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h508 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h508
  have h509 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h509
  have _h507 : Nonempty (Circle × Circle) := inferInstance
  propLogic162 _ _ _ _ _ Shared01.fact45 Shared01.fact52 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact214 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h512 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h514 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h514
  have h515 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h515
  have _h513 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact60 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact215 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact14 Shared01.fact14 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact216 : TopologyByExample.EberleinCompactSpace (sp3) :=
  propLogic140 _ _ _ Shared01.fact50 fact215 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact217 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact15 Shared01.fact15 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact218 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic140 _ _ _ Shared01.fact51 fact217 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact219 : ¬(PreconnectedSpace (sp3)) :=
  have _h526 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h528 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h528
  have h529 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h529
  have _h527 : Nonempty (Circle × Circle) := inferInstance
  propLogic89 _ _ _ Shared01.fact49 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact220 : CompactSpace (Circle × Circle) :=
  propLogic144 _ _ Shared01.fact1 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact221 : CompactSpace (sp3) :=
  propLogic140 _ _ _ Shared01.fact45 fact220 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact222 : ¬(Finite ℕ) :=
  have h537 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h537
  (by
    let X := ℕ
    let h_infinite := h537
    exact (Infinite.not_finite))
private theorem fact223 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic139 _ _ fact222 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact224 : Countable ℕ :=
  have h541 : Countable ℕ := inferInstance
  let : Countable ℕ := h541
  (by
    let X := ℕ
    let h_countable := h541
    exact (inferInstance))
private theorem fact225 : Countable (OnePoint (ℕ)) :=
  propLogic136 _ _ fact224 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact226 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact227 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic1 _ _ fact226 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem fact228 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic136 _ _ fact227 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem fact229 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact230 : WeaklyLocallyCompactSpace ℕ :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact231 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem fact232 : T2Space ℕ :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem fact233 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact234 : SecondCountableTopology ℕ :=
  propLogic2 _ _ _ fact231 fact233 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
private theorem fact235 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem fact236 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic137 _ _ _ _ fact230 fact232 fact235 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem fact237 : CompactSpace (OnePoint (ℕ)) :=
  propLogic91 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact238 : T2Space (OnePoint (ℕ)) :=
  propLogic92 _ _ _ fact232 fact230 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact239 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem fact240 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic163 _ _ _ _ fact232 fact230 fact239 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact241 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact242 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic136 _ _ fact241 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact243 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic164 _ _ _ _ _ fact237 fact238 fact240 fact242 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact244 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact245 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic136 _ _ fact244 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
private theorem fact246 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact243 fact245 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact247 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic136 _ _ fact233 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h588 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h587 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic165 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact224 fact229 h588
    exact h587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h589 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h586 : FirstCountableTopology (OnePoint (ℕ)) := propLogic54 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact248 fact245 h589
    exact h586
private theorem fact250 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ _ _ fact237 fact238 fact240 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem fact251 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic7 _ _ fact250 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem fact252 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic7 _ _ fact224 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem fact253 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic136 _ _ fact252 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem fact254 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h601 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h600 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic7 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) fact248 h601
    exact h600
private theorem fact256 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
private theorem fact257 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic95 _ _ fact256 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem fact258 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic45 _ _ _ fact257 fact223 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact259 : PerfectlyNormalSpace ℕ :=
  propLogic7 _ _ fact231 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ)))
private theorem fact260 : CompletelyNormalSpace ℕ :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ)))
private theorem fact261 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic98 _ _ _ _ fact260 fact232 fact230 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact262 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic3 _ _ fact261 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint (ℕ))))
private theorem fact263 : T1Space ℕ :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
private theorem fact264 : T1Space (OnePoint (ℕ)) :=
  propLogic136 _ _ fact263 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact265 : NormalSpace (OnePoint (ℕ)) :=
  propLogic148 _ _ _ _ fact232 fact230 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact266 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ _ fact225 fact264 fact265 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem fact267 : ZeroDimensionalSpace ℕ :=
  propLogic7 _ _ fact229 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem fact268 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic99 _ _ _ fact267 fact230 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact269 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) :=
  propLogic44 _ _ _ fact257 fact223 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (ℕ))))
private theorem fact270 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact238 fact269 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (ℕ))))
private theorem fact271 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic148 _ _ _ _ fact232 fact230 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact272 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic9 _ _ _ _ fact271 fact238 fact258 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))))
private theorem fact273 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ _ fact237 fact246 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem fact274 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact275 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic36 _ _ _ fact242 fact264 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact276 : ¬(CompactSpace ℕ) :=
  propLogic42 _ _ _ fact229 fact222 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem fact277 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic77 _ _ fact276 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact278 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact275 fact277 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact279 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact280 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact279 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact281 : ¬(Finite (sp0)) :=
  have _h653 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h654 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact280 («conditional_rule.product-finite» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact282 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact283 : ¬(Countable (sp0)) :=
  have _h659 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h660 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact282 («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact284 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic78 _ _ Shared01.fact120 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact285 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic18 _ _ _ fact7 fact284 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) (h1 := h1) (h2 := h2))
private theorem fact286 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic78 _ _ Shared01.fact152 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact287 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic18 _ _ _ fact12 fact286 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact288 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h671 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h672 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact16 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact289 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h675 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic69 _ _ fact18 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact290 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h678 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic69 _ _ fact20 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact291 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic88 _ _ Shared01.fact144 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact292 : ¬(FirstCountableTopology (sp0)) :=
  have _h683 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic69 _ _ fact291 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact293 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic77 _ _ Shared01.fact151 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact294 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h689 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h690 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic62 _ _ _ fact293 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact295 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic12 _ _ fact294 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact296 : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic78 _ _ Shared01.fact138 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact297 : SequentialSpace (sp0) :=
  propLogic64 _ _ _ _ _ _ _ _ _ fact10 fact11 fact23 fact296 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact298 : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic152 _ _ _ _ Shared01.fact121 Shared01.fact124 Shared01.fact139 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact299 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic66 _ _ _ _ _ _ _ fact10 fact11 fact34 fact298 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact300 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic78 _ _ Shared01.fact145 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact301 : SeqCompactSpace (sp0) :=
  propLogic18 _ _ _ fact39 fact300 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact302 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact303 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact304 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic19 _ _ _ fact29 fact303 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact305 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic24 _ _ _ fact302 fact304 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact306 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h714 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h715 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic72 _ _ _ fact305 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact307 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic7 _ _ Shared01.fact124 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact308 : T2Space (sp0) :=
  propLogic18 _ _ _ fact11 fact307 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact309 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic41 _ _ _ fact308 fact301 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact310 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h724 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic69 _ _ fact15 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact311 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h727 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h728 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic73 _ _ _ fact46 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact312 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h731 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic69 _ _ fact14 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact313 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h734 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h735 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic73 _ _ _ fact49 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact314 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact315 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic30 _ _ _ _ fact314 fact11 fact55 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact316 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h742 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h743 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact315 («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h746 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h747 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact55 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact318 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
private theorem fact319 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact318 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact320 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact321 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact322 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic22 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact323 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h758 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic69 _ _ fact322 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact324 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact325 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic23 _ _ _ _ _ fact10 fact11 fact280 fact324 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4))
private theorem fact326 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h765 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h766 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic73 _ _ _ fact325 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact327 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h769 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h770 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic74 _ _ _ _ _ fact10 fact63 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact328 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h773 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h774 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact65 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact329 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h777 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h778 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact68 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact330 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h781 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h782 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic63 _ _ _ fact67 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact331 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic91 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact332 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact331 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact333 : PreconnectedSpace (sp0) :=
  propLogic18 _ _ _ fact320 fact332 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact334 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  have _h792 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic7 _ _ Shared01.fact121 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact335 : CompactSpace (sp0) :=
  propLogic18 _ _ _ fact10 fact334 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact336 : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact337 : ¬(Finite (sp1)) :=
  have _h798 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h799 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact77 («conditional_rule.product-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact338 : ¬(Countable (sp1)) :=
  have _h802 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h803 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact76 («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact339 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h806 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h807 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact81 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact340 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic18 _ _ _ fact87 Shared00.fact108 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact341 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h812 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h813 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact91 («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact342 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic18 _ _ _ fact83 Shared00.fact72 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact343 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp1)))
private theorem fact344 : ¬(FirstCountableTopology (sp1)) :=
  have _h820 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic69 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact345 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h824 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h825 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ _ _ fact98 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact346 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic12 _ _ fact345 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact347 : ¬(SequentialSpace (sp1)) :=
  have _h829 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h830 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ _ _ fact102 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact348 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h833 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h834 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ _ _ fact104 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact349 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h838 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h839 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic123 _ _ _ fact80 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact350 : T2Space (sp1) :=
  propLogic18 _ _ _ fact84 Shared00.fact87 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact351 : ¬(SeqCompactSpace (sp1)) :=
  propLogic51 _ _ _ fact349 fact350 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact352 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h845 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h846 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic72 _ _ _ fact109 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact353 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h849 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic69 _ _ fact90 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact354 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h852 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h853 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ _ _ fact113 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact355 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h856 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic69 _ _ fact89 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact356 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h859 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h860 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ _ _ fact116 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact357 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h863 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h864 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact118 («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h867 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h868 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact123 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact359 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h871 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic69 _ _ fact132 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact360 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h874 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h875 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic73 _ _ _ fact136 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact361 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h878 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h879 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic74 _ _ _ _ _ fact74 fact138 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact362 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h882 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h883 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ Shared00.fact85 («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact363 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h886 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h887 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact141 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact364 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h890 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h891 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic63 _ _ _ fact143 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact365 : PreconnectedSpace (sp1) :=
  propLogic18 _ _ _ fact127 Shared00.fact70 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact366 : CompactSpace (sp1) :=
  propLogic18 _ _ _ fact74 Shared00.fact67 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact367 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem fact368 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem fact369 : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact370 : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic26 _ _ _ _ fact367 fact368 fact369 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact371 : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact372 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact373 : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogic17 _ _ _ _ fact367 fact368 fact372 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact374 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic20 _ _ _ _ fact367 fact368 fact373 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h3 := h3))
private theorem fact375 : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem fact376 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact377 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic16 _ _ _ fact367 fact376 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact378 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact379 : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact372 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact380 : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact381 : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact382 : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact383 : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact384 : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic15 _ _ _ fact380 fact383 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact385 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic45 _ _ _ fact384 fact371 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact386 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem fact387 : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic18 _ _ _ fact386 fact368 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact388 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact389 : SigmaCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact367 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact390 : LindelofSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact391 : ¬(HereditarilyLindelofSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact392 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic19 _ _ _ fact390 fact391 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact393 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic12 _ _ fact378 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact394 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic25 _ _ _ _ _ fact367 fact368 fact372 fact370 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact395 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem fact396 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact397 : ¬(IndiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact398 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic16 _ _ _ fact395 fact397 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact399 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic22 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact400 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic23 _ _ _ _ _ fact367 fact368 fact371 fact388 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h4 := h4))
private theorem fact401 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact402 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact401 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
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
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact148, fact149, fact150, fact151, fact152, fact154, fact155, fact156, fact158, fact159, fact160, fact157, fact163, fact164, fact161, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact175, fact176, fact177, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact157) (dec_false fact163) (dec_true fact164) (dec_true fact161) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact179, fact162⟩, realises93⟩
-- 0011000111111100000000000110: product(concentric-circles, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (Circle × Circle)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) := ⟨fact180, fact181, fact183, fact185, fact186, fact187, fact188, fact190, fact191, fact193, fact195, fact196, fact198, fact199, fact202, fact203, fact207, fact206, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact216, fact218, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  Core.mk_realises 100679564 (dec_false fact180) (dec_false fact181) (dec_true fact183) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact190) (dec_true fact191) (dec_true fact193) (dec_true fact195) (dec_true fact196) (dec_true fact198) (dec_true fact199) (dec_false fact202) (dec_false fact203) (dec_false fact207) (dec_false fact206) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact216) (dec_true fact218) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (Circle × Circle)), inferInstance, ⟨fact221, fact201⟩, realises110⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact223, fact225, fact228, fact236, fact246, fact247, fact245, fact249, fact250, fact251, fact254, fact255, fact257, fact258, fact262, fact266, fact240, fact261, fact253, fact242, fact268, fact270, fact272, fact248, fact273, fact243, fact274, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact223) (dec_true fact225) (dec_true fact228) (dec_true fact236) (dec_true fact246) (dec_true fact247) (dec_true fact245) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_true fact254) (dec_true fact255) (dec_true fact257) (dec_true fact258) (dec_false fact262) (dec_true fact266) (dec_true fact240) (dec_true fact261) (dec_true fact253) (dec_true fact242) (dec_true fact268) (dec_false fact270) (dec_false fact272) (dec_true fact248) (dec_true fact273) (dec_true fact243) (dec_true fact274) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact237, fact238⟩, realises127⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact281, fact283, fact285, fact287, fact288, fact289, fact290, fact292, fact295, fact297, fact299, fact294, fact301, fact306, fact309, fact310, fact311, fact312, fact313, fact316, fact317, fact323, fact326, fact327, fact328, fact329, fact330, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact281) (dec_false fact283) (dec_true fact285) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact292) (dec_false fact295) (dec_true fact297) (dec_true fact299) (dec_false fact294) (dec_true fact301) (dec_true fact306) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact316) (dec_false fact317) (dec_false fact323) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact335, fact308⟩, realises134⟩
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact280, fact282, fact7, fact12, fact16, fact18, fact20, fact23, fact28, fact29, fact34, fact336, fact39, fact305, fact324, fact15, fact46, fact14, fact49, fact315, fact55, fact322, fact325, fact63, fact65, fact68, fact67, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact280) (dec_false fact282) (dec_true fact7) (dec_true fact12) (dec_false fact16) (dec_false fact18) (dec_false fact20) (dec_true fact23) (dec_true fact28) (dec_true fact29) (dec_true fact34) (dec_true fact336) (dec_true fact39) (dec_true fact305) (dec_false fact324) (dec_false fact15) (dec_false fact46) (dec_false fact14) (dec_false fact49) (dec_false fact315) (dec_false fact55) (dec_false fact322) (dec_false fact325) (dec_false fact63) (dec_false fact65) (dec_false fact68) (dec_false fact67) (dec_true fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact10, fact11⟩, realises141⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact346, fact347, fact348, fact345, fact351, fact352, fact349, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact345) (dec_false fact351) (dec_true fact352) (dec_true fact349) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact366, fact350⟩, realises148⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨Shared00.fact23, Shared00.fact12, Shared00.fact0, Shared00.fact10, Shared00.fact33, Shared00.fact30, Shared00.fact14, Shared00.fact13, Shared00.fact25, Shared00.fact24, Shared00.fact15, Shared00.fact29, Shared00.fact36, Shared00.fact19, Shared00.fact9, Shared00.fact34, Shared00.fact28, Shared00.fact4, Shared00.fact31, Shared00.fact35, Shared00.fact37, Shared00.fact21, Shared00.fact22, Shared00.fact3, Shared00.fact17, Shared00.fact18, Shared00.fact11, Shared00.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false Shared00.fact23) (dec_false Shared00.fact12) (dec_false Shared00.fact0) (dec_true Shared00.fact10) (dec_false Shared00.fact33) (dec_false Shared00.fact30) (dec_false Shared00.fact14) (dec_false Shared00.fact13) (dec_false Shared00.fact25) (dec_false Shared00.fact24) (dec_false Shared00.fact15) (dec_true Shared00.fact29) (dec_true Shared00.fact36) (dec_true Shared00.fact19) (dec_false Shared00.fact9) (dec_false Shared00.fact34) (dec_false Shared00.fact28) (dec_true Shared00.fact4) (dec_false Shared00.fact31) (dec_false Shared00.fact35) (dec_false Shared00.fact37) (dec_false Shared00.fact21) (dec_false Shared00.fact22) (dec_true Shared00.fact3) (dec_false Shared00.fact17) (dec_false Shared00.fact18) (dec_false Shared00.fact11) (dec_true Shared00.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨Shared00.fact2, Shared00.fact5⟩, realises159⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨fact77, fact76, fact81, fact87, fact91, fact83, fact94, fact96, fact99, fact102, fact104, fact98, fact75, fact109, fact80, fact90, fact113, fact89, fact116, fact118, fact123, fact132, fact136, fact138, fact108, fact141, fact143, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false fact77) (dec_false fact76) (dec_false fact81) (dec_true fact87) (dec_false fact91) (dec_true fact83) (dec_true fact94) (dec_false fact96) (dec_false fact99) (dec_false fact102) (dec_false fact104) (dec_false fact98) (dec_false fact75) (dec_true fact109) (dec_true fact80) (dec_false fact90) (dec_false fact113) (dec_false fact89) (dec_false fact116) (dec_false fact118) (dec_false fact123) (dec_false fact132) (dec_false fact136) (dec_false fact138) (dec_true fact108) (dec_false fact141) (dec_false fact143) (dec_true fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨fact74, fact84⟩, realises163⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact371, fact370, fact373, fact374, fact377, fact378, fact375, fact372, fact379, fact380, fact381, fact382, fact384, fact385, fact388, fact392, fact386, fact387, fact393, fact394, fact398, fact399, fact400, fact369, fact376, fact401, fact402, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact371) (dec_false fact370) (dec_true fact373) (dec_true fact374) (dec_false fact377) (dec_false fact378) (dec_false fact375) (dec_true fact372) (dec_true fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_true fact384) (dec_true fact385) (dec_false fact388) (dec_false fact392) (dec_true fact386) (dec_true fact387) (dec_false fact393) (dec_false fact394) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact369) (dec_false fact376) (dec_true fact401) (dec_true fact402) (dec_true fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨fact367, fact368⟩, realises172⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
