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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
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
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp1 := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
private noncomputable abbrev sp2 := (TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)
private noncomputable abbrev sp3 := (TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)
private noncomputable abbrev sp4 := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev sp5 := (TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)
private noncomputable abbrev sp6 := (TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)
private noncomputable abbrev sp7 := TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)
private noncomputable abbrev sp8 := (Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)
private noncomputable abbrev sp9 := (ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)
private theorem fact0 : ¬(Finite (sp1)) :=
  have _h2 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h3 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact56 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact1 : ¬(Countable (sp1)) :=
  have _h6 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h7 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact45 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h10 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h11 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact33 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
private theorem fact4 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic144 _ _ _ fact3 Shared01.fact43 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h16 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h17 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact66 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact6 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact8 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h22 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic71 _ _ fact7 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact9 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h25 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic71 _ _ fact6 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact10 : ¬(FirstCountableTopology (sp1)) :=
  have _h28 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic71 _ _ Shared01.fact46 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact11 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
private theorem fact12 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
private theorem fact14 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic145 _ _ _ _ _ _ _ fact12 Shared01.fact48 fact13 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact15 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact16 : ¬(SequentialSpace (sp1)) :=
  have _h37 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h38 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared01.fact57 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact17 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h41 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h42 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared01.fact48 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact18 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
private theorem fact19 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
private theorem fact20 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact21 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h48 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h45 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic16 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) fact18 fact20 h48
    exact h45
private theorem fact22 : SeqCompactSpace (sp1) :=
  propLogic144 _ _ _ fact21 Shared01.fact69 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact23 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h51 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h52 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic123 _ _ _ Shared01.fact52 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact24 : T2Space (sp1) :=
  propLogic144 _ _ _ fact11 Shared01.fact38 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact25 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic2 _ _ _ fact24 fact22 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact26 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact27 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact28 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact29 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic15 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact30 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h67 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic71 _ _ fact29 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact31 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h70 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h71 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared01.fact61 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact32 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
private theorem fact33 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact35 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic86 _ _ _ _ _ _ _ _ _ Shared01.fact67 fact12 fact32 fact34 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact36 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h78 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h79 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared01.fact64 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact37 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h82 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h83 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact68 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact38 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h86 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h87 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact70 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic14 _ _ fact13 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact40 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic19 _ _ _ fact11 fact39 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact41 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h94 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic71 _ _ fact40 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact42 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h97 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h98 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared01.fact55 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact43 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h101 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * - 
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h100 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact35 h101
  exact h100
private theorem fact44 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h103 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h104 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact50 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact45 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h107 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h108 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact51 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact46 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h111 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h112 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared01.fact44 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact47 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
private theorem fact48 : ¬(PreconnectedSpace (sp1)) :=
  have _h115 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h116 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic92 _ _ _ fact47 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact49 : CompactSpace (sp1) :=
  propLogic144 _ _ _ fact19 Shared01.fact35 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact50 : ¬(Finite (sp6)) :=
  propLogic65 _ _ _ Shared00.fact89 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact51 : ¬(Countable (sp6)) :=
  propLogic65 _ _ _ Shared00.fact82 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact52 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic65 _ _ _ Shared00.fact68 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact53 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic65 _ _ _ Shared00.fact67 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact54 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic65 _ _ _ Shared00.fact97 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact55 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic65 _ _ _ Shared00.fact81 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact56 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65 _ _ _ Shared00.fact84 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact57 : ¬(FirstCountableTopology (sp6)) :=
  propLogic65 _ _ _ Shared00.fact94 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact58 : FrechetUrysohnSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact79 Shared01.fact127 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact59 : SequentialSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact85 Shared01.fact128 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact60 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact86 Shared01.fact129 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact61 : TopologyByExample.RadialSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact80 Shared01.fact147 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact62 : SeqCompactSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact83 Shared01.fact151 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact63 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic74 _ _ _ Shared00.fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact64 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic70 _ _ _ Shared00.fact78 Shared01.fact122 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact65 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic65 _ _ _ Shared00.fact98 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact66 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact69 Shared01.fact137 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact67 : CompletelyNormalSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact70 Shared01.fact120 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic65 _ _ _ Shared00.fact95 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact149 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact71 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic65 _ _ _ Shared00.fact91 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact72 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic65 _ _ _ Shared00.fact93 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact73 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ Shared00.fact65 Shared01.fact118 Shared00.fact96 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact74 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic65 _ _ _ Shared00.fact88 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact75 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact132 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact76 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic63 _ _ _ Shared01.fact125 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact77 : ¬(PreconnectedSpace (sp6)) :=
  have _h175 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h176 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact78 : CompactSpace (sp6) :=
  propLogic67 _ _ _ Shared00.fact65 Shared01.fact118 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact79 : T2Space (sp6) :=
  propLogic67 _ _ _ Shared00.fact66 Shared01.fact133 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact80 : ¬(Finite (sp8)) :=
  propLogic65 _ _ _ Shared03.fact51 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact81 : ¬(Countable (sp8)) :=
  propLogic65 _ _ _ Shared03.fact54 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact82 : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
private theorem fact83 : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogic0 _ _ fact82 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1))
private theorem fact84 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic67 _ _ _ Shared03.fact42 fact83 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact85 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h193 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h192 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact85 h193
    exact h192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h196 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h195 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic1 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact85 h196
    exact h195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h197 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h194 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact87 h197
    exact h194
private theorem fact89 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube :=
  propLogic10 _ _ _ _ fact86 fact88 fact83 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h3 := h3))
private theorem fact90 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic67 _ _ _ Shared03.fact78 fact89 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact91 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
private theorem fact92 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact86 fact92 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic63 _ _ _ fact93 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact95 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact96 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic63 _ _ _ fact95 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact97 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic63 _ _ _ fact91 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact98 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
private theorem fact99 : FirstCountableTopology (sp8) :=
  propLogic67 _ _ _ Shared03.fact41 fact98 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact100 : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact101 : FrechetUrysohnSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact68 fact100 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact102 : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact103 : SequentialSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact75 fact102 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact104 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact105 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact61 fact104 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact106 : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact107 : TopologyByExample.RadialSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact72 fact106 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact108 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h234 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h231 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic16 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact87 fact108 h234
    exact h231
private theorem fact110 : SeqCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact76 fact109 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact111 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic74 _ _ _ Shared03.fact66 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact112 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogic14 _ _ fact83 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact113 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic70 _ _ _ Shared03.fact48 fact112 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact114 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact115 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact116 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact117 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic15 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact118 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic63 _ _ _ fact117 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h254 : (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicHilbertCube := h1
      let : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
    have h253 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogic21 (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact86 fact87 fact98 h254
    exact h253
private theorem fact120 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact69 fact119 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h258 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h257 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact87 h258
    exact h257
private theorem fact122 : CompletelyNormalSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact44 fact121 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact123 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact124 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic63 _ _ _ fact123 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact125 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic65 _ _ _ Shared03.fact73 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic65 _ _ _ Shared03.fact79 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact127 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic65 _ _ _ Shared03.fact65 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact128 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic65 _ _ _ Shared03.fact67 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact129 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic89 _ _ _ _ _ Shared03.fact38 fact86 Shared03.fact70 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact130 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic63 _ _ _ fact92 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact131 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := by
  have h279 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) → (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicHilbertCube
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube := h1
    let : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
  have h278 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := propLogic49 (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) fact131 fact87 fact95 h279
  exact h278
private theorem fact133 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact134 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic63 _ _ _ fact133 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact135 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic63 _ _ _ fact132 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact136 : ¬(PreconnectedSpace (sp8)) :=
  have _h285 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h286 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact137 : CompactSpace (sp8) :=
  propLogic67 _ _ _ Shared03.fact38 fact86 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact138 : T2Space (sp8) :=
  propLogic67 _ _ _ Shared03.fact40 fact88 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact139 : ¬(Finite (sp3)) :=
  have _h293 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h294 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact162 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact140 : ¬(Countable (sp3)) :=
  have _h297 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h298 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact151 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact141 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h301 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h302 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact139 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact142 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic144 _ _ _ fact3 Shared02.fact147 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact143 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h307 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h308 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact169 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact144 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h311 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic71 _ _ fact7 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact145 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h314 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic71 _ _ fact6 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact146 : ¬(FirstCountableTopology (sp3)) :=
  have _h317 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic71 _ _ Shared02.fact152 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact147 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic145 _ _ _ _ _ _ _ fact12 Shared02.fact154 fact13 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact148 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact149 : ¬(SequentialSpace (sp3)) :=
  have _h324 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h325 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared02.fact163 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact150 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h328 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h329 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared02.fact154 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact151 : SeqCompactSpace (sp3) :=
  propLogic144 _ _ _ fact21 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact152 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h334 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h335 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic123 _ _ _ Shared02.fact158 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact153 : T2Space (sp3) :=
  propLogic144 _ _ _ fact11 Shared02.fact149 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact154 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact153 fact151 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact155 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h342 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic71 _ _ fact29 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact156 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h345 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h346 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared02.fact165 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact157 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic86 _ _ _ _ _ _ _ _ _ Shared02.fact170 fact12 fact32 fact34 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact158 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h351 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h352 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared02.fact168 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h355 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h356 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact150 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact160 : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
private theorem fact161 : ZeroDimensionalSpace (sp3) :=
  propLogic144 _ _ _ fact160 Shared02.fact143 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact162 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h361 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic71 _ _ fact40 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact163 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h364 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h365 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic146 _ _ _ Shared02.fact161 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h368 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * - 
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h367 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact157 h368
  exact h367
private theorem fact165 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h370 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h371 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact156 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact166 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h374 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h375 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact157 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact167 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h378 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h379 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact148 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact168 : ¬(PreconnectedSpace (sp3)) :=
  have _h382 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h383 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic97 _ _ _ Shared02.fact145 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact169 : CompactSpace (sp3) :=
  propLogic144 _ _ _ fact19 Shared02.fact140 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact170 : ¬(Finite (sp5)) :=
  propLogic92 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact171 : ¬(Countable (sp5)) :=
  propLogic92 _ _ _ Shared02.fact151 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact172 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared02.fact139 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact173 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic141 _ _ _ _ Shared01.fact212 Shared01.fact211 Shared01.fact218 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
private theorem fact174 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic93 _ _ _ Shared02.fact147 fact173 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact175 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact169 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact176 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact167 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact177 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic92 _ _ _ Shared02.fact153 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact178 : ¬(FirstCountableTopology (sp5)) :=
  propLogic92 _ _ _ Shared02.fact152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact179 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact164 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact180 : ¬(SequentialSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact163 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact181 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact154 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact182 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
private theorem fact183 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact184 : TopologyByExample.RadialSpace (sp5) :=
  propLogic93 _ _ _ Shared02.fact166 fact183 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact185 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
private theorem fact186 : SeqCompactSpace (sp5) :=
  propLogic93 _ _ _ Shared02.fact171 fact185 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact187 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic99 _ _ _ Shared02.fact158 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact188 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic95 _ _ _ Shared01.fact211 Shared01.fact212 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
private theorem fact189 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2 _ _ _ fact188 fact185 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact190 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic100 _ _ _ Shared02.fact146 fact189 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact191 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact170 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact192 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact165 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact193 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic71 _ _ Shared01.fact210 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
private theorem fact194 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic97 _ _ _ fact193 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact195 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact168 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact150 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact197 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic102 _ _ _ Shared01.fact219 Shared01.fact212 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
private theorem fact198 : ZeroDimensionalSpace (sp5) :=
  propLogic93 _ _ _ Shared02.fact143 fact197 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact199 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic92 _ _ _ Shared02.fact160 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact200 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact161 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact201 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic94 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h449 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * - 
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h448 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact193 h449
  exact h448
private theorem fact203 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ Shared02.fact140 fact201 fact202 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact204 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact156 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact205 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact157 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact206 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact148 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact207 : T1Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ Shared02.fact149 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact208 : T0Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact209 : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic78 _ _ _ Shared02.fact143 fact208 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact210 : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact211 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic140 _ _ Shared01.fact214 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
private theorem fact212 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic140 _ _ Shared01.fact215 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
private theorem fact213 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact214 : TotallyDisconnectedSpace (sp5) :=
  propLogic93 _ _ _ fact210 fact213 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact215 : ¬(DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4 _ _ Shared02.fact150 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact216 : ¬(DiscreteTopology (sp5)) :=
  propLogic92 _ _ _ fact215 («conditional_rule.sum-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact217 : ¬(PreconnectedSpace (sp5)) :=
  propLogic19 _ _ _ fact214 fact216 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact218 : CompactSpace (sp5) :=
  propLogic93 _ _ _ Shared02.fact140 fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact219 : T2Space (sp5) :=
  propLogic93 _ _ _ Shared02.fact149 fact188 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact220 : ¬(Finite (sp4)) :=
  propLogic97 _ _ _ Shared03.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact221 : ¬(Countable (sp4)) :=
  propLogic97 _ _ _ Shared03.fact16 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact222 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic92 _ _ _ Shared02.fact139 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact223 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic93 _ _ _ Shared02.fact147 Shared03.fact37 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact224 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact225 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact226 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ Shared03.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact227 : ¬(FirstCountableTopology (sp4)) :=
  propLogic92 _ _ _ Shared02.fact152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact228 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact164 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact229 : ¬(SequentialSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact163 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact230 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact154 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact231 : TopologyByExample.RadialSpace (sp4) :=
  propLogic93 _ _ _ Shared02.fact166 Shared03.fact21 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact232 : SeqCompactSpace (sp4) :=
  propLogic93 _ _ _ Shared02.fact171 Shared03.fact22 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact233 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic123 _ _ _ Shared03.fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact234 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic100 _ _ _ Shared02.fact146 Shared03.fact14 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact235 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact236 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact165 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact237 : CompletelyNormalSpace (sp4) :=
  propLogic93 _ _ _ Shared02.fact142 Shared03.fact7 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact238 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact30 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact239 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact240 : ZeroDimensionalSpace (sp4) :=
  propLogic93 _ _ _ Shared02.fact143 Shared03.fact8 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact241 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic97 _ _ _ Shared03.fact26 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact242 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact28 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact243 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic124 _ _ _ _ _ Shared02.fact140 Shared03.fact2 Shared03.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact244 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic97 _ _ _ Shared03.fact20 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact245 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact157 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact246 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic92 _ _ _ Shared02.fact148 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact247 : ¬(PreconnectedSpace (sp4)) :=
  have _h538 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  have _h539 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact248 : CompactSpace (sp4) :=
  propLogic93 _ _ _ Shared02.fact140 Shared03.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact249 : T2Space (sp4) :=
  propLogic93 _ _ _ Shared02.fact149 Shared03.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact250 : ¬(Finite (sp2)) :=
  propLogic97 _ _ _ Shared01.fact56 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact251 : ¬(Countable (sp2)) :=
  propLogic97 _ _ _ Shared01.fact45 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact252 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic97 _ _ _ Shared01.fact33 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact253 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic93 _ _ _ fact3 Shared01.fact43 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact254 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact66 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact255 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact63 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact256 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ Shared01.fact47 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact257 : ¬(FirstCountableTopology (sp2)) :=
  propLogic97 _ _ _ Shared01.fact46 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact258 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact58 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact259 : ¬(SequentialSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact57 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact260 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact48 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h569 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h568 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) fact18 h569
    exact h568
private theorem fact262 : TopologyByExample.RadialSpace (sp2) :=
  propLogic93 _ _ _ fact261 Shared01.fact62 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact263 : SeqCompactSpace (sp2) :=
  propLogic93 _ _ _ fact21 Shared01.fact69 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact264 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic123 _ _ _ Shared01.fact52 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h578 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h577 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact18 h578
    exact h577
private theorem fact266 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic14 _ _ fact265 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact267 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic100 _ _ _ fact266 Shared01.fact42 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact268 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact67 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact269 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact61 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact270 : CompletelyNormalSpace (sp2) :=
  propLogic93 _ _ _ fact265 Shared01.fact37 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact271 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact64 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact68 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact70 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact274 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic97 _ _ _ Shared01.fact54 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact275 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact55 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h598 : (((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      let Y : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder)))
    have h597 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic135 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact19 Shared01.fact35 fact18 Shared01.fact36 h598
    exact h597
private theorem fact277 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact50 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact278 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact51 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact279 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic97 _ _ _ Shared01.fact44 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact280 : ¬(PreconnectedSpace (sp2)) :=
  have _h606 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h607 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact281 : CompactSpace (sp2) :=
  propLogic93 _ _ _ fact19 Shared01.fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact282 : T2Space (sp2) :=
  propLogic93 _ _ _ fact11 Shared01.fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact283 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact284 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact285 : ¬(Finite (sp9)) :=
  propLogic92 _ _ _ fact284 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact286 : ¬(Countable (sp9)) :=
  propLogic92 _ _ _ fact283 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact287 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact288 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact287 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact289 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic93 _ _ _ fact288 Shared01.fact116 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact290 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ Shared02.fact138 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact291 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic93 _ _ _ fact290 Shared01.fact152 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact292 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact144 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact293 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact124 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact294 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic97 _ _ _ Shared01.fact123 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact295 : FirstCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact131 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact296 : FirstCountableTopology (sp9) :=
  propLogic93 _ _ _ fact295 Shared01.fact126 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact297 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
private theorem fact298 : FrechetUrysohnSpace (sp9) :=
  propLogic93 _ _ _ fact297 Shared01.fact127 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact299 : SequentialSpace (ℕ → Bool) :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
private theorem fact300 : SequentialSpace (sp9) :=
  propLogic93 _ _ _ fact299 Shared01.fact128 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact301 : SecondCountableTopology (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact130 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact302 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact303 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact304 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic93 _ _ _ fact303 Shared01.fact129 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact305 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h655 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h654 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic1 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact305 h655
    exact h654
private theorem fact307 : TopologyByExample.RadialSpace (sp9) :=
  propLogic93 _ _ _ fact306 Shared01.fact147 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact308 : SeqCompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact134 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact309 : SeqCompactSpace (sp9) :=
  propLogic93 _ _ _ fact308 Shared01.fact151 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact310 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic7 _ _ _ fact308 fact284 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact311 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic99 _ _ _ fact310 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h668 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h667 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact305 h668
    exact h667
private theorem fact313 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic14 _ _ fact312 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
private theorem fact314 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic100 _ _ _ fact313 Shared01.fact122 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact315 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact146 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact316 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact121 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact317 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
private theorem fact318 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic93 _ _ _ fact317 Shared01.fact137 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact319 : CompletelyNormalSpace (sp9) :=
  propLogic93 _ _ _ fact312 Shared01.fact120 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact320 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact138 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact321 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic85 _ _ Shared02.fact119 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact322 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic92 _ _ _ fact321 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact323 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact148 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact324 : T2Space (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact135 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact325 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic23 _ _ _ fact308 fact284 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact326 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic19 _ _ _ fact324 fact325 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact327 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic92 _ _ _ fact326 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact328 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact118 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact329 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic24 _ _ _ _ fact328 fact324 fact310 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact330 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic92 _ _ _ fact329 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact331 : CompactSpace (ℕ → Bool) :=
  propLogic81 _ _ Shared02.fact115 («conditional_rule.countable-power-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h706 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.LexicographicSquare
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))
    have h703 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic135 (CompactSpace TopologyByExample.LexicographicSquare) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact331 Shared01.fact118 fact305 Shared01.fact119 h706
    exact h703
private theorem fact333 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact131 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact334 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact132 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact335 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic97 _ _ _ Shared01.fact125 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact336 : ¬(PreconnectedSpace (sp9)) :=
  have _h714 : Nonempty (ℕ → Bool) := inferInstance
  have _h715 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic73 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact337 : CompactSpace (sp9) :=
  propLogic93 _ _ _ fact331 Shared01.fact118 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact338 : T2Space (sp9) :=
  propLogic93 _ _ _ fact324 Shared01.fact133 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact339 : ¬(Finite TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic45 _ _ fact13 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact340 : ¬(Countable TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic43 _ _ _ _ fact19 fact11 fact33 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact341 : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum :=
  propLogic12 _ _ _ _ fact19 fact11 fact32 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact342 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact343 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic11 _ _ _ fact19 fact342 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact344 : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact345 : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact346 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h738 : (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
      let : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h737 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic21 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact19 fact18 fact32 h738
    exact h737
private theorem fact348 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact349 : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact350 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic24 _ _ _ _ fact349 fact11 fact13 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
  have h747 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
  have h746 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := propLogic28 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) fact18 fact343 h747
  exact h746
private theorem fact352 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact351 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact353 : ¬(SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ Shared02.fact152 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact354 : ¬(SecondCountableTopology (sp7)) :=
  propLogic80 _ _ fact353 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact355 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact356 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic91 _ _ Shared02.fact167 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact357 : ¬(Countable (sp7)) :=
  propLogic4 _ _ fact356 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact358 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic91 _ _ Shared02.fact139 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact359 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic81 _ _ Shared02.fact147 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact360 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic80 _ _ Shared02.fact169 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact361 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic91 _ _ Shared02.fact153 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact362 : ¬(FirstCountableTopology (sp7)) :=
  propLogic91 _ _ Shared02.fact152 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact363 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic80 _ _ Shared02.fact164 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact364 : ¬(SequentialSpace (sp7)) :=
  propLogic91 _ _ Shared02.fact163 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact365 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic154 _ _ _ _ Shared02.fact140 Shared02.fact149 Shared02.fact154 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact366 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic80 _ _ Shared02.fact154 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact367 : SeqCompactSpace (sp7) :=
  propLogic81 _ _ Shared02.fact171 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact368 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h780 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic94 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact369 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic91 _ _ Shared02.fact146 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact370 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic91 _ _ Shared02.fact170 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact371 : T2Space (sp7) :=
  propLogic1 _ _ Shared02.fact149 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact372 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic71 _ _ Shared02.fact170 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact373 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic8 _ _ _ fact371 fact372 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact374 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic91 _ _ Shared02.fact168 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact375 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h795 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic73 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact376 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h798 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic73 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact377 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h802 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic73 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact378 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic4 _ _ fact377 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact379 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic80 _ _ Shared02.fact162 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact380 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic80 _ _ Shared02.fact156 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact381 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic91 _ _ Shared02.fact157 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact382 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic91 _ _ Shared02.fact148 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact383 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic94 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact384 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact385 : CompactSpace (sp7) :=
  have _h818 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ Shared02.fact140 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact386 : ¬(SecondCountableTopology (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact90 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact387 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact388 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact84 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact389 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact390 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic128 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact77 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact391 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact76 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact392 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact106 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact393 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic128 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact86 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact394 : ¬(FirstCountableTopology (sp0)) :=
  propLogic128 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact98 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact395 : FrechetUrysohnSpace (sp0) :=
  propLogic132 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact82 Shared01.fact127 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact396 : SequentialSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact87 Shared01.fact128 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact397 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic132 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact88 Shared01.fact129 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact398 : TopologyByExample.RadialSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact83 Shared01.fact147 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact399 : SeqCompactSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact111 Shared01.fact151 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact400 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic163 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact102 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact401 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic131 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact81 Shared01.fact122 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact402 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact108 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact403 : TopologyByExample.HereditarilyParacompactSpace (sp0) :=
  propLogic129 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact78 Shared01.fact137 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact404 : CompletelyNormalSpace (sp0) :=
  propLogic132 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact79 Shared01.fact120 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact405 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact103 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact406 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact110 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact407 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact109 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact408 : T2Space (sp0) :=
  propLogic129 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact75 Shared01.fact133 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact409 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic89 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact113 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact410 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic28 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact411 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic165 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact97 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact412 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h873 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp0)) → (FirstCountableTopology (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp0))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp0))
  have h872 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic26 (TopologyByExample.CountablyTightSpace (sp0)) (FirstCountableTopology (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) fact397 fact394 h873
  exact h872
private theorem fact413 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic3 _ _ fact393 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact414 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic164 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared01.fact132 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact415 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic164 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared01.fact125 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact416 : PreconnectedSpace (sp0) :=
  propLogic132 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact80 Shared01.fact121 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact417 : CompactSpace (sp0) :=
  propLogic132 _ _ _ _ _ Shared02.fact100 Shared01.fact135 Shared02.fact74 Shared01.fact118 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact418 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ Shared01.fact150 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact419 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ Shared01.fact124 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact420 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
private theorem fact421 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact420 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact422 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic29 _ _ _ Shared01.fact134 fact421 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
private theorem fact423 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ Shared01.fact123 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact424 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic5 _ _ _ Shared01.fact121 fact423 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact425 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic6 _ _ _ _ _ Shared01.fact118 Shared01.fact133 fact418 Shared01.fact122 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4))
-- 0001000000001100000000000000: product(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact0, fact1, fact2, fact4, fact5, fact8, fact9, fact10, fact15, fact16, fact17, fact14, fact22, fact23, fact25, fact30, fact31, fact35, fact36, fact37, fact38, fact41, fact42, fact43, fact44, fact45, fact46, fact48⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (12296 : Nat).testBit i.val) :=
  Core.mk_realises 12296 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_true fact4) (dec_false fact5) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact14) (dec_true fact22) (dec_true fact23) (dec_false fact25) (dec_false fact30) (dec_false fact31) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact49, fact24⟩, realises1⟩
-- 0000000011111100110000000000: sum(fort-two-to-c, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212736 : Nat).testBit i.val) :=
  Core.mk_realises 212736 (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact78, fact79⟩, realises25⟩
-- 0011000111111100110000000000: sum(circle, lexicographic-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(Finite ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), @OrderTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) := ⟨fact80, fact81, fact84, fact90, fact94, fact96, fact97, fact99, fact101, fact103, fact105, fact107, fact110, fact111, fact113, fact118, fact120, fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact134, fact135, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) = (fun i ↦ (212876 : Nat).testBit i.val) :=
  Core.mk_realises 212876 (dec_false fact80) (dec_false fact81) (dec_true fact84) (dec_true fact90) (dec_false fact94) (dec_false fact96) (dec_false fact97) (dec_true fact99) (dec_true fact101) (dec_true fact103) (dec_true fact105) (dec_true fact107) (dec_true fact110) (dec_true fact111) (dec_false fact113) (dec_false fact118) (dec_true fact120) (dec_true fact122) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact134) (dec_false fact135) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212876 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), inferInstance, ⟨fact137, fact138⟩, realises27⟩
-- 0001000000001100000010000000: product(lexicographic-interval-cantor, lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) := ⟨fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact148, fact149, fact150, fact147, fact151, fact152, fact154, fact155, fact156, fact157, fact158, fact159, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  Core.mk_realises 1060872 (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact147) (dec_true fact151) (dec_true fact152) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact169, fact153⟩, realises30⟩
-- 0001000000011100000010000000: sum(lexicographic-cube-kappa, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact170, fact171, fact172, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact184, fact186, fact187, fact190, fact191, fact192, fact194, fact195, fact196, fact198, fact199, fact200, fact203, fact204, fact205, fact206, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact184) (dec_true fact186) (dec_true fact187) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact218, fact219⟩, realises37⟩
-- 0001000000011100010010000000: sum(lexicographic-cube-kappa, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  Core.mk_realises 1193992 (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, ⟨fact248, fact249⟩, realises54⟩
-- 0001000000011100010000010000: sum(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact262, fact263, fact264, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  Core.mk_realises 8534024 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact281, fact282⟩, realises82⟩
-- 0011000111111100110000010000: sum(cantor-set, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact285, fact286, fact289, fact291, fact292, fact293, fact294, fact296, fact298, fact300, fact304, fact307, fact309, fact311, fact314, fact315, fact318, fact319, fact320, fact322, fact323, fact327, fact330, fact332, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  Core.mk_realises 8601484 (dec_false fact285) (dec_false fact286) (dec_true fact289) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact296) (dec_true fact298) (dec_true fact300) (dec_true fact304) (dec_true fact307) (dec_true fact309) (dec_true fact311) (dec_false fact314) (dec_false fact315) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact327) (dec_false fact330) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact337, fact338⟩, realises84⟩
-- 0011000111111100110010010000: lexicographic-interval-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(Finite TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(Countable TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space)) := ⟨fact339, fact340, fact341, fact3, fact343, fact7, fact6, fact32, fact344, fact345, fact346, fact261, fact21, fact13, fact266, fact29, fact347, fact265, fact348, fact33, fact160, fact40, fact350, fact18, fact342, fact352, fact351, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.LexicographicIntervalCantor.Space) = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  Core.mk_realises 9650060 (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact3) (dec_false fact343) (dec_false fact7) (dec_false fact6) (dec_true fact32) (dec_true fact344) (dec_true fact345) (dec_true fact346) (dec_true fact261) (dec_true fact21) (dec_true fact13) (dec_false fact266) (dec_false fact29) (dec_true fact347) (dec_true fact265) (dec_false fact348) (dec_false fact33) (dec_true fact160) (dec_false fact40) (dec_false fact350) (dec_true fact18) (dec_false fact342) (dec_false fact352) (dec_false fact351) (dec_false fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicIntervalCantor.Space), inferInstance, ⟨fact19, fact11⟩, realises89⟩
-- 0001000000001100000000000001: uniform-cone(lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) := ⟨fact355, fact357, fact358, fact359, fact360, fact356, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact373, fact372, fact374, fact375, fact376, fact378, fact377, fact379, fact380, fact381, fact382, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  Core.mk_realises 134230024 (dec_false fact355) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact356) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact373) (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact378) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact385, fact371⟩, realises131⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact387, fact389, fact390, fact391, fact392, fact388, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false fact387) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact388) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_true fact396) (dec_true fact397) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact417, fact408⟩, realises155⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact418, fact419, Shared01.fact116, Shared01.fact152, Shared01.fact144, Shared01.fact124, Shared01.fact123, Shared01.fact126, Shared01.fact127, Shared01.fact128, Shared01.fact129, Shared01.fact147, Shared01.fact151, fact422, Shared01.fact122, Shared01.fact146, Shared01.fact137, Shared01.fact120, Shared01.fact138, Shared01.fact149, Shared01.fact148, fact424, fact425, Shared01.fact119, Shared01.fact131, Shared01.fact132, Shared01.fact125, Shared01.fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact418) (dec_false fact419) (dec_true Shared01.fact116) (dec_true Shared01.fact152) (dec_false Shared01.fact144) (dec_false Shared01.fact124) (dec_false Shared01.fact123) (dec_true Shared01.fact126) (dec_true Shared01.fact127) (dec_true Shared01.fact128) (dec_true Shared01.fact129) (dec_true Shared01.fact147) (dec_true Shared01.fact151) (dec_true fact422) (dec_false Shared01.fact122) (dec_false Shared01.fact146) (dec_true Shared01.fact137) (dec_true Shared01.fact120) (dec_false Shared01.fact138) (dec_false Shared01.fact149) (dec_false Shared01.fact148) (dec_false fact424) (dec_false fact425) (dec_true Shared01.fact119) (dec_false Shared01.fact131) (dec_false Shared01.fact132) (dec_false Shared01.fact125) (dec_true Shared01.fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨Shared01.fact118, Shared01.fact133⟩, realises164⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
