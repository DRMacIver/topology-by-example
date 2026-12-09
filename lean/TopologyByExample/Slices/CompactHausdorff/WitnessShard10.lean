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
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
  propLogic89 _ _ _ Shared01.fact60 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact1 : ¬(Countable (sp1)) :=
  have _h6 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h7 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact49 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact2 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h10 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h11 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact37 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact3 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
private theorem fact4 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic57 _ _ _ fact3 Shared01.fact47 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact5 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h16 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h17 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact70 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact6 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
private theorem fact7 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact8 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h22 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic43 _ _ fact7 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact9 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h25 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic43 _ _ fact6 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact10 : ¬(FirstCountableTopology (sp1)) :=
  have _h28 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic43 _ _ Shared01.fact50 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact11 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
private theorem fact12 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact13 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
private theorem fact14 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic160 _ _ _ _ _ _ _ fact12 Shared01.fact52 fact13 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact15 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact16 : ¬(SequentialSpace (sp1)) :=
  have _h37 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h38 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared01.fact61 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact17 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h41 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h42 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared01.fact52 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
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
    have h45 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic22 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) fact18 fact20 h48
    exact h45
private theorem fact22 : SeqCompactSpace (sp1) :=
  propLogic57 _ _ _ fact21 Shared01.fact73 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact23 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h51 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h52 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic142 _ _ _ Shared01.fact56 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact24 : T2Space (sp1) :=
  propLogic57 _ _ _ fact11 Shared01.fact42 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact25 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic2 _ _ _ fact24 fact22 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact26 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact27 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact28 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact29 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic21 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact30 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h67 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic43 _ _ fact29 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact31 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h70 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h71 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared01.fact65 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact32 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
private theorem fact33 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact35 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic60 _ _ _ _ _ _ _ _ _ Shared01.fact71 fact12 fact32 fact34 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact36 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h78 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h79 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared01.fact68 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact37 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h82 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h83 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact72 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact38 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h86 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h87 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact74 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact39 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic13 _ _ fact13 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact40 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic24 _ _ _ fact11 fact39 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact41 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h94 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic43 _ _ fact40 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact42 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h97 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h98 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared01.fact59 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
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
  propLogic89 _ _ _ Shared01.fact54 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact45 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h107 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h108 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact55 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact46 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h111 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h112 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared01.fact48 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact47 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
private theorem fact48 : ¬(PreconnectedSpace (sp1)) :=
  have _h115 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h116 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic67 _ _ _ fact47 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact49 : CompactSpace (sp1) :=
  propLogic57 _ _ _ fact19 Shared01.fact39 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact50 : ¬(Finite (sp6)) :=
  propLogic98 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact51 : ¬(Countable (sp6)) :=
  propLogic98 _ _ _ Shared00.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact52 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared03.fact207 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact53 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic98 _ _ _ Shared03.fact206 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact54 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic98 _ _ _ Shared00.fact129 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact55 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact253 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact56 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared03.fact240 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact57 : ¬(FirstCountableTopology (sp6)) :=
  propLogic98 _ _ _ Shared03.fact214 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact58 : FrechetUrysohnSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact245 Shared01.fact165 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact59 : SequentialSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact246 Shared01.fact166 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact60 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact247 Shared01.fact167 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact61 : TopologyByExample.RadialSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact252 Shared01.fact185 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact62 : SeqCompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact233 Shared01.fact189 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact63 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic106 _ _ _ Shared00.fact124 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact64 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic103 _ _ _ Shared01.fact339 Shared01.fact160 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact65 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact215 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact66 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact267 Shared01.fact175 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact67 : CompletelyNormalSpace (sp6) :=
  propLogic100 _ _ _ Shared01.fact338 Shared01.fact158 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact254 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact187 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact70 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact186 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact71 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic98 _ _ _ Shared00.fact123 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact72 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic98 _ _ _ Shared00.fact125 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact73 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact204 Shared01.fact156 Shared03.fact256 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact74 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic98 _ _ _ Shared00.fact120 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact75 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact76 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact163 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact77 : ¬(PreconnectedSpace (sp6)) :=
  have _h175 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  have _h176 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact78 : CompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact204 Shared01.fact156 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact79 : T2Space (sp6) :=
  propLogic100 _ _ _ Shared03.fact205 Shared01.fact171 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact80 : ¬(Finite (sp8)) :=
  propLogic98 _ _ _ Shared03.fact81 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact81 : ¬(Countable (sp8)) :=
  propLogic98 _ _ _ Shared03.fact84 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact82 : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
private theorem fact83 : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogic0 _ _ fact82 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1))
private theorem fact84 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact72 fact83 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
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
  propLogic100 _ _ _ Shared03.fact108 fact89 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact91 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
private theorem fact92 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact86 fact92 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic96 _ _ _ fact93 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact95 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact96 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic96 _ _ _ fact95 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact97 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ fact91 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact98 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
private theorem fact99 : FirstCountableTopology (sp8) :=
  propLogic100 _ _ _ Shared03.fact71 fact98 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact100 : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact101 : FrechetUrysohnSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact99 fact100 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact102 : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact103 : SequentialSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact105 fact102 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact104 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact105 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact90 fact104 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact106 : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact107 : TopologyByExample.RadialSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact103 fact106 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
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
    have h231 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic22 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact87 fact108 h234
    exact h231
private theorem fact110 : SeqCompactSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact106 fact109 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact111 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic106 _ _ _ Shared03.fact97 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact112 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogic13 _ _ fact83 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact113 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic103 _ _ _ Shared03.fact78 fact112 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact114 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact115 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact116 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact117 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic21 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact118 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic96 _ _ _ fact117 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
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
    have h253 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogic18 (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact86 fact87 fact98 h254
    exact h253
private theorem fact120 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact100 fact119 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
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
  propLogic100 _ _ _ Shared03.fact74 fact121 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact123 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact124 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic96 _ _ _ fact123 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact125 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic98 _ _ _ Shared03.fact104 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic98 _ _ _ Shared03.fact109 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact127 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic98 _ _ _ Shared03.fact96 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact128 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic98 _ _ _ Shared03.fact98 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact129 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact68 fact86 Shared03.fact101 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact130 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic96 _ _ _ fact92 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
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
  have h278 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := propLogic48 (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) fact131 fact87 fact95 h279
  exact h278
private theorem fact133 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact134 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic96 _ _ _ fact133 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact135 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic96 _ _ _ fact132 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact136 : ¬(PreconnectedSpace (sp8)) :=
  have _h285 : Nonempty Circle := TopologyByExample.Circle.nonempty
  have _h286 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact137 : CompactSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact68 fact86 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact138 : T2Space (sp8) :=
  propLogic100 _ _ _ Shared03.fact70 fact88 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact139 : ¬(Finite (sp3)) :=
  have _h293 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h294 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact218 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact140 : ¬(Countable (sp3)) :=
  have _h297 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h298 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact207 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact141 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h301 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h302 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact195 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact142 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic57 _ _ _ fact3 Shared00.fact203 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact143 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h307 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h308 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact225 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact144 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h311 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic43 _ _ fact7 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact145 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h314 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic43 _ _ fact6 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact146 : ¬(FirstCountableTopology (sp3)) :=
  have _h317 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  propLogic43 _ _ Shared00.fact208 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact147 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic160 _ _ _ _ _ _ _ fact12 Shared00.fact210 fact13 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact148 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact149 : ¬(SequentialSpace (sp3)) :=
  have _h324 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h325 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared00.fact219 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact150 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h328 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h329 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared00.fact210 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact151 : SeqCompactSpace (sp3) :=
  propLogic57 _ _ _ fact21 Shared00.fact227 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact152 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h334 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h335 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic142 _ _ _ Shared00.fact214 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact153 : T2Space (sp3) :=
  propLogic57 _ _ _ fact11 Shared00.fact205 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact154 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact153 fact151 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact155 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h342 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic43 _ _ fact29 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact156 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h345 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h346 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared00.fact221 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact157 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic60 _ _ _ _ _ _ _ _ _ Shared00.fact226 fact12 fact32 fact34 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact158 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h351 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h352 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared00.fact224 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact159 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h355 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h356 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact206 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact160 : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
private theorem fact161 : ZeroDimensionalSpace (sp3) :=
  propLogic57 _ _ _ fact160 Shared00.fact199 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact162 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h361 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic43 _ _ fact40 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact163 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h364 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h365 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic64 _ _ _ Shared00.fact217 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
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
  propLogic89 _ _ _ Shared00.fact212 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact166 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h374 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h375 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact213 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact167 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h378 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h379 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact204 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact168 : ¬(PreconnectedSpace (sp3)) :=
  have _h382 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h383 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic89 _ _ _ Shared00.fact201 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact169 : CompactSpace (sp3) :=
  propLogic57 _ _ _ fact19 Shared00.fact196 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact170 : ¬(Finite (sp5)) :=
  propLogic67 _ _ _ Shared00.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact171 : ¬(Countable (sp5)) :=
  propLogic67 _ _ _ Shared00.fact207 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact172 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ Shared00.fact195 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact173 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic119 _ _ _ Shared00.fact203 Shared02.fact229 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact174 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact225 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact175 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact223 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact176 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic67 _ _ _ Shared00.fact209 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact177 : ¬(FirstCountableTopology (sp5)) :=
  propLogic67 _ _ _ Shared00.fact208 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact178 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact220 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact179 : ¬(SequentialSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact219 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact180 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact210 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact181 : TopologyByExample.RadialSpace (sp5) :=
  propLogic119 _ _ _ Shared00.fact222 Shared02.fact221 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact182 : SeqCompactSpace (sp5) :=
  propLogic119 _ _ _ Shared00.fact227 Shared02.fact217 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact183 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic120 _ _ _ Shared00.fact214 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact184 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic121 _ _ _ Shared00.fact202 Shared02.fact218 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact185 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact226 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact186 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact221 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact187 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic89 _ _ _ Shared02.fact213 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact188 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact224 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact189 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact206 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact190 : ZeroDimensionalSpace (sp5) :=
  propLogic119 _ _ _ Shared00.fact199 Shared02.fact233 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact191 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic67 _ _ _ Shared00.fact216 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact192 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact217 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact193 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared00.fact196 Shared02.fact209 Shared02.fact220 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact194 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact212 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact195 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact213 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact196 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic67 _ _ _ Shared00.fact204 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact197 : T1Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ Shared00.fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact198 : T0Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact199 : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic110 _ _ _ Shared00.fact199 fact198 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact200 : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact201 : TotallyDisconnectedSpace (sp5) :=
  propLogic119 _ _ _ fact200 Shared02.fact226 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact202 : ¬(DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4 _ _ Shared00.fact206 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact203 : ¬(DiscreteTopology (sp5)) :=
  propLogic67 _ _ _ fact202 («conditional_rule.sum-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact204 : ¬(PreconnectedSpace (sp5)) :=
  propLogic24 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact205 : CompactSpace (sp5) :=
  propLogic119 _ _ _ Shared00.fact196 Shared02.fact209 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact206 : T2Space (sp5) :=
  propLogic119 _ _ _ Shared00.fact205 Shared02.fact216 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact207 : ¬(Finite (sp4)) :=
  propLogic89 _ _ _ Shared03.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact208 : ¬(Countable (sp4)) :=
  propLogic89 _ _ _ Shared03.fact16 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact209 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic67 _ _ _ Shared00.fact195 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact210 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic119 _ _ _ Shared00.fact203 Shared03.fact37 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact213 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared03.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact214 : ¬(FirstCountableTopology (sp4)) :=
  propLogic67 _ _ _ Shared00.fact208 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact215 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic67 _ _ _ Shared00.fact220 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact216 : ¬(SequentialSpace (sp4)) :=
  propLogic67 _ _ _ Shared00.fact219 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact217 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic67 _ _ _ Shared00.fact210 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact218 : TopologyByExample.RadialSpace (sp4) :=
  propLogic119 _ _ _ Shared00.fact222 Shared03.fact21 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact219 : SeqCompactSpace (sp4) :=
  propLogic119 _ _ _ Shared00.fact227 Shared03.fact22 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact220 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic142 _ _ _ Shared03.fact27 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact221 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic121 _ _ _ Shared00.fact202 Shared03.fact14 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact222 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact223 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared00.fact221 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact224 : CompletelyNormalSpace (sp4) :=
  propLogic119 _ _ _ Shared00.fact198 Shared03.fact7 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact225 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact30 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact226 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact36 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact227 : ZeroDimensionalSpace (sp4) :=
  propLogic119 _ _ _ Shared00.fact199 Shared03.fact8 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact228 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic89 _ _ _ Shared03.fact26 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact229 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact28 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact230 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared00.fact196 Shared03.fact2 Shared03.fact33 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact231 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic89 _ _ _ Shared03.fact20 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact232 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared00.fact213 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact233 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic67 _ _ _ Shared00.fact204 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact234 : ¬(PreconnectedSpace (sp4)) :=
  have _h516 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  have _h517 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact235 : CompactSpace (sp4) :=
  propLogic119 _ _ _ Shared00.fact196 Shared03.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact236 : T2Space (sp4) :=
  propLogic119 _ _ _ Shared00.fact205 Shared03.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact237 : ¬(Finite (sp2)) :=
  propLogic89 _ _ _ Shared01.fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact238 : ¬(Countable (sp2)) :=
  propLogic89 _ _ _ Shared01.fact49 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact239 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic89 _ _ _ Shared01.fact37 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact240 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic119 _ _ _ fact3 Shared01.fact47 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact241 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact70 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact242 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact67 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact243 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared01.fact51 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact244 : ¬(FirstCountableTopology (sp2)) :=
  propLogic89 _ _ _ Shared01.fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact245 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact62 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact246 : ¬(SequentialSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact61 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact247 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact52 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h547 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h546 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) fact18 h547
    exact h546
private theorem fact249 : TopologyByExample.RadialSpace (sp2) :=
  propLogic119 _ _ _ fact248 Shared01.fact66 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact250 : SeqCompactSpace (sp2) :=
  propLogic119 _ _ _ fact21 Shared01.fact73 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact251 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic142 _ _ _ Shared01.fact56 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h556 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h555 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact18 h556
    exact h555
private theorem fact253 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic13 _ _ fact252 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact254 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic121 _ _ _ fact253 Shared01.fact46 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact255 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact71 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact256 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact65 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact257 : CompletelyNormalSpace (sp2) :=
  propLogic119 _ _ _ fact252 Shared01.fact41 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact258 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact68 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact259 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact72 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact74 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact261 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic89 _ _ _ Shared01.fact58 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact262 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact59 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h576 : (((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      let Y : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder)))
    have h575 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic154 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact19 Shared01.fact39 fact18 Shared01.fact40 h576
    exact h575
private theorem fact264 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact54 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact265 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact55 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact266 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact48 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact267 : ¬(PreconnectedSpace (sp2)) :=
  have _h584 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  have _h585 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact268 : CompactSpace (sp2) :=
  propLogic119 _ _ _ fact19 Shared01.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact269 : T2Space (sp2) :=
  propLogic119 _ _ _ fact11 Shared01.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact270 : ¬(Finite (sp9)) :=
  propLogic67 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact271 : ¬(Countable (sp9)) :=
  propLogic67 _ _ _ Shared02.fact94 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact272 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact76 Shared01.fact154 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact273 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic119 _ _ _ Shared02.fact131 Shared01.fact190 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact182 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact162 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact276 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic89 _ _ _ Shared01.fact161 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact277 : FirstCountableTopology (sp9) :=
  propLogic119 _ _ _ Shared03.fact223 Shared01.fact164 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact278 : FrechetUrysohnSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact118 Shared01.fact165 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact279 : SequentialSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact123 Shared01.fact166 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact280 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic119 _ _ _ Shared03.fact244 Shared01.fact167 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact281 : TopologyByExample.RadialSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact121 Shared01.fact185 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact282 : SeqCompactSpace (sp9) :=
  propLogic119 _ _ _ Shared03.fact231 Shared01.fact189 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact283 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic120 _ _ _ Shared02.fact114 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact284 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic121 _ _ _ Shared02.fact89 Shared01.fact160 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact285 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact184 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact286 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact120 Shared01.fact175 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact287 : CompletelyNormalSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact81 Shared01.fact158 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact288 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact176 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact289 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic67 _ _ _ Shared03.fact260 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact186 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact291 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic67 _ _ _ Shared02.fact113 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact292 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic67 _ _ _ Shared02.fact115 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h638 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.LexicographicSquare
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))
    have h637 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic154 (CompactSpace TopologyByExample.LexicographicSquare) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact211 Shared01.fact156 Shared02.fact80 Shared01.fact157 h638
    exact h637
private theorem fact294 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact169 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact295 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact170 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact296 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic89 _ _ _ Shared01.fact163 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact297 : ¬(PreconnectedSpace (sp9)) :=
  have _h646 : Nonempty (ℕ → Bool) := inferInstance
  have _h647 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact298 : CompactSpace (sp9) :=
  propLogic119 _ _ _ Shared03.fact211 Shared01.fact156 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact299 : T2Space (sp9) :=
  propLogic119 _ _ _ Shared03.fact227 Shared01.fact171 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact300 : ¬(Finite TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic34 _ _ fact13 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact301 : ¬(Countable TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic15 _ _ _ _ fact19 fact11 fact33 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact302 : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum :=
  propLogic19 _ _ _ _ fact19 fact11 fact32 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact303 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact6 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact304 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic11 _ _ _ fact19 fact303 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact305 : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact306 : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact307 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h670 : (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * - 
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
      let : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h669 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic18 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact19 fact18 fact32 h670
    exact h669
private theorem fact309 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact310 : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact311 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic28 _ _ _ _ fact310 fact11 fact13 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
  have h679 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
    clear * - 
    let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
  have h678 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := propLogic14 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) fact18 fact304 h679
  exact h678
private theorem fact313 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact314 : ¬(SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ Shared00.fact208 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact315 : ¬(SecondCountableTopology (sp7)) :=
  propLogic79 _ _ fact314 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact316 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact317 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic69 _ _ Shared00.fact223 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact318 : ¬(Countable (sp7)) :=
  propLogic4 _ _ fact317 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact319 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic69 _ _ Shared00.fact195 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact320 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic58 _ _ Shared00.fact203 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact321 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic79 _ _ Shared00.fact225 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact322 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic69 _ _ Shared00.fact209 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact323 : ¬(FirstCountableTopology (sp7)) :=
  propLogic69 _ _ Shared00.fact208 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact324 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic79 _ _ Shared00.fact220 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact325 : ¬(SequentialSpace (sp7)) :=
  propLogic69 _ _ Shared00.fact219 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact326 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic164 _ _ _ _ Shared00.fact196 Shared00.fact205 Shared00.fact210 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact327 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic79 _ _ Shared00.fact210 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact328 : SeqCompactSpace (sp7) :=
  propLogic58 _ _ Shared00.fact227 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact329 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h712 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic41 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact330 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic69 _ _ Shared00.fact202 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact331 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic69 _ _ Shared00.fact226 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact332 : T2Space (sp7) :=
  propLogic1 _ _ Shared00.fact205 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact333 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic43 _ _ Shared00.fact226 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact334 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic8 _ _ _ fact332 fact333 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact335 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic69 _ _ Shared00.fact224 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact336 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h727 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h730 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact338 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h734 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic105 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact339 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact340 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic79 _ _ Shared00.fact218 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact341 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic79 _ _ Shared00.fact212 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact342 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic69 _ _ Shared00.fact213 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact343 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic69 _ _ Shared00.fact204 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact344 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic41 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact345 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact346 : CompactSpace (sp7) :=
  have _h750 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  propLogic1 _ _ Shared00.fact196 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact347 : ¬(SecondCountableTopology (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact151 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact348 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact349 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact145 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact350 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact351 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic147 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact138 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact352 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact137 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact353 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact167 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact354 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic147 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact147 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact355 : ¬(FirstCountableTopology (sp0)) :=
  propLogic147 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact159 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact356 : FrechetUrysohnSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact143 Shared01.fact165 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact357 : SequentialSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact148 Shared01.fact166 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact358 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact149 Shared01.fact167 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact359 : TopologyByExample.RadialSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact144 Shared01.fact185 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact360 : SeqCompactSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact172 Shared01.fact189 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact361 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic168 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact163 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact362 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic150 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact142 Shared01.fact160 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact363 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact169 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact364 : TopologyByExample.HereditarilyParacompactSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact139 Shared01.fact175 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact365 : CompletelyNormalSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact140 Shared01.fact158 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact366 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact164 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact367 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact171 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact170 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact369 : T2Space (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact136 Shared01.fact171 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact370 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact174 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact371 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic14 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact372 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic170 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact158 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h805 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp0)) → (FirstCountableTopology (sp0)) := by
    clear * - 
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp0))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp0))
  have h804 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic30 (TopologyByExample.CountablyTightSpace (sp0)) (FirstCountableTopology (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) fact358 fact355 h805
  exact h804
private theorem fact374 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact375 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic169 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared01.fact170 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact376 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic169 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared01.fact163 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact377 : PreconnectedSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact141 Shared01.fact159 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact378 : CompactSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact161 Shared01.fact173 Shared02.fact135 Shared01.fact156 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact379 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ Shared01.fact188 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact380 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ Shared01.fact162 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact381 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
private theorem fact382 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact383 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic32 _ _ _ Shared01.fact172 fact382 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
private theorem fact384 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ Shared01.fact161 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact385 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic5 _ _ _ Shared01.fact159 fact384 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact386 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic6 _ _ _ _ _ Shared01.fact156 Shared01.fact171 fact379 Shared01.fact160 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4))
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
theorem witness37 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact205, fact206⟩, realises37⟩
-- 0001000000011100010010000000: sum(lexicographic-cube-kappa, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  Core.mk_realises 1193992 (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, ⟨fact235, fact236⟩, realises54⟩
-- 0001000000011100010000010000: sum(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact249, fact250, fact251, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  Core.mk_realises 8534024 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact268, fact269⟩, realises82⟩
-- 0011000111111100110000010000: sum(cantor-set, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  Core.mk_realises 8601484 (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact298, fact299⟩, realises84⟩
-- 0011000111111100110010010000: lexicographic-interval-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(Finite TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(Countable TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space)) := ⟨fact300, fact301, fact302, fact3, fact304, fact7, fact6, fact32, fact305, fact306, fact307, fact248, fact21, fact13, fact253, fact29, fact308, fact252, fact309, fact33, fact160, fact40, fact311, fact18, fact303, fact313, fact312, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.LexicographicIntervalCantor.Space) = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  Core.mk_realises 9650060 (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact3) (dec_false fact304) (dec_false fact7) (dec_false fact6) (dec_true fact32) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_true fact248) (dec_true fact21) (dec_true fact13) (dec_false fact253) (dec_false fact29) (dec_true fact308) (dec_true fact252) (dec_false fact309) (dec_false fact33) (dec_true fact160) (dec_false fact40) (dec_false fact311) (dec_true fact18) (dec_false fact303) (dec_false fact313) (dec_false fact312) (dec_false fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicIntervalCantor.Space), inferInstance, ⟨fact19, fact11⟩, realises89⟩
-- 0001000000001100000000000001: uniform-cone(lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) := ⟨fact316, fact318, fact319, fact320, fact321, fact317, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact334, fact333, fact335, fact336, fact337, fact339, fact338, fact340, fact341, fact342, fact343, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  Core.mk_realises 134230024 (dec_false fact316) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact317) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact334) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact339) (dec_false fact338) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact346, fact332⟩, realises131⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact348, fact350, fact351, fact352, fact353, fact349, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false fact348) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact349) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact378, fact369⟩, realises155⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact379, fact380, Shared01.fact154, Shared01.fact190, Shared01.fact182, Shared01.fact162, Shared01.fact161, Shared01.fact164, Shared01.fact165, Shared01.fact166, Shared01.fact167, Shared01.fact185, Shared01.fact189, fact383, Shared01.fact160, Shared01.fact184, Shared01.fact175, Shared01.fact158, Shared01.fact176, Shared01.fact187, Shared01.fact186, fact385, fact386, Shared01.fact157, Shared01.fact169, Shared01.fact170, Shared01.fact163, Shared01.fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact379) (dec_false fact380) (dec_true Shared01.fact154) (dec_true Shared01.fact190) (dec_false Shared01.fact182) (dec_false Shared01.fact162) (dec_false Shared01.fact161) (dec_true Shared01.fact164) (dec_true Shared01.fact165) (dec_true Shared01.fact166) (dec_true Shared01.fact167) (dec_true Shared01.fact185) (dec_true Shared01.fact189) (dec_true fact383) (dec_false Shared01.fact160) (dec_false Shared01.fact184) (dec_true Shared01.fact175) (dec_true Shared01.fact158) (dec_false Shared01.fact176) (dec_false Shared01.fact187) (dec_false Shared01.fact186) (dec_false fact385) (dec_false fact386) (dec_true Shared01.fact157) (dec_false Shared01.fact169) (dec_false Shared01.fact170) (dec_false Shared01.fact163) (dec_true Shared01.fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨Shared01.fact156, Shared01.fact171⟩, realises164⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
