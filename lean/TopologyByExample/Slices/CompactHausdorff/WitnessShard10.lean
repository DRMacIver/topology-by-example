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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := by
  have h2 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.nonempty
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  have h4 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  exact h4
private theorem fact2 : ¬(Finite (sp1)) :=
  have _h3 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h5 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact97 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact3 : ¬(Countable (sp1)) :=
  have _h8 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h9 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact86 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact4 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h12 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h13 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact74 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact5 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
private theorem fact6 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic48 _ _ _ fact5 Shared00.fact84 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact7 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h18 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h19 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact108 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact8 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
private theorem fact9 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact10 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h24 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic15 _ _ fact9 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact11 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h27 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic15 _ _ fact8 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact12 : ¬(FirstCountableTopology (sp1)) :=
  have _h30 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  propLogic15 _ _ Shared00.fact87 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact13 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
private theorem fact14 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact15 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
private theorem fact16 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic161 _ _ _ _ _ _ _ fact14 Shared00.fact89 fact15 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact17 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact18 : ¬(SequentialSpace (sp1)) :=
  have _h39 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h40 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic55 _ _ _ Shared00.fact98 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact19 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h43 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h44 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic55 _ _ _ Shared00.fact89 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact20 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
private theorem fact21 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
private theorem fact22 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact23 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h50 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h47 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) fact20 fact22 h50
    exact h47
private theorem fact24 : SeqCompactSpace (sp1) :=
  propLogic48 _ _ _ fact23 Shared00.fact111 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h53 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h54 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic142 _ _ _ Shared00.fact93 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact26 : T2Space (sp1) :=
  propLogic48 _ _ _ fact13 Shared00.fact79 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact27 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic2 _ _ _ fact26 fact24 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact28 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact29 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact30 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact31 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic31 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact32 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h69 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic15 _ _ fact31 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact33 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h72 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h73 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic55 _ _ _ Shared00.fact103 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact34 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
private theorem fact35 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
private theorem fact36 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact37 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic51 _ _ _ _ _ _ _ _ _ Shared00.fact109 fact14 fact34 fact36 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact38 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h80 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h81 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic55 _ _ _ Shared00.fact106 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h84 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h85 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact110 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact40 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h88 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h89 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact41 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic21 _ _ fact15 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact42 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic24 _ _ _ fact13 fact41 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact43 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h96 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic15 _ _ fact42 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact44 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h99 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h100 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic55 _ _ _ Shared00.fact96 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact45 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := by
  have h103 : (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) → (CompletelyNormalSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp1))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp1))
  have h102 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact37 h103
  exact h102
private theorem fact46 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h105 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h106 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact91 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact47 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h109 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h110 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact92 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact48 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h113 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h114 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic82 _ _ _ Shared00.fact85 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact49 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
private theorem fact50 : ¬(PreconnectedSpace (sp1)) :=
  have _h117 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h118 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic57 _ _ _ fact49 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact51 : CompactSpace (sp1) :=
  propLogic48 _ _ _ fact21 Shared00.fact76 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact52 : ¬(Finite (sp6)) :=
  propLogic98 _ _ _ Shared03.fact191 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact53 : ¬(Countable (sp6)) :=
  propLogic98 _ _ _ Shared03.fact184 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact54 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic98 _ _ _ Shared03.fact170 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact55 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic98 _ _ _ Shared03.fact169 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact56 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact200 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact57 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact183 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact58 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic98 _ _ _ Shared03.fact186 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact59 : ¬(FirstCountableTopology (sp6)) :=
  propLogic98 _ _ _ Shared03.fact197 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact60 : FrechetUrysohnSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact181 Shared01.fact161 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact61 : SequentialSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact187 Shared01.fact162 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact62 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact188 Shared01.fact163 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact63 : TopologyByExample.RadialSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact182 Shared01.fact182 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact64 : SeqCompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact185 Shared01.fact186 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic106 _ _ _ Shared03.fact194 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact66 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic103 _ _ _ Shared03.fact180 Shared01.fact156 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact67 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact201 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact68 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact171 Shared01.fact172 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact69 : CompletelyNormalSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact172 Shared01.fact154 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact70 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact198 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact71 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact184 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact183 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact73 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic98 _ _ _ Shared03.fact193 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact74 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact195 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact75 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact167 Shared01.fact152 Shared03.fact199 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact76 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic98 _ _ _ Shared03.fact190 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact77 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact166 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact78 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact159 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h177 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty TopologyByExample.LexicographicSquare := by
  have h179 : Nonempty TopologyByExample.LexicographicSquare := inferInstance
  exact h179
private theorem fact81 : ¬(PreconnectedSpace (sp6)) :=
  have _h178 : Nonempty TopologyByExample.FortTwoToC.Space := condition79
  have _h180 : Nonempty TopologyByExample.LexicographicSquare := condition80
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact82 : CompactSpace (sp6) :=
  propLogic100 _ _ _ Shared03.fact167 Shared01.fact152 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact83 : T2Space (sp6) :=
  propLogic100 _ _ _ Shared03.fact168 Shared01.fact167 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact84 : ¬(Finite (sp8)) :=
  propLogic98 _ _ _ Shared03.fact69 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact85 : ¬(Countable (sp8)) :=
  propLogic98 _ _ _ Shared03.fact56 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact86 : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
private theorem fact87 : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogic0 _ _ fact86 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1))
private theorem fact88 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic100 _ _ _ Shared03.fact44 fact87 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact89 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h197 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h196 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact89 h197
    exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact91 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h200 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h199 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic1 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact89 h200
    exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h201 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h198 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact91 h201
    exact h198
private theorem fact93 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube :=
  propLogic10 _ _ _ _ fact90 fact92 fact87 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h3 := h3))
private theorem fact94 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic100 _ _ _ Shared03.fact80 fact93 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact95 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
private theorem fact96 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact97 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact90 fact96 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact98 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic96 _ _ _ fact97 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact99 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact100 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic96 _ _ _ fact99 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact101 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ fact95 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact102 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
private theorem fact103 : FirstCountableTopology (sp8) :=
  propLogic100 _ _ _ Shared03.fact43 fact102 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact104 : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact105 : FrechetUrysohnSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact72 fact104 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact106 : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact107 : SequentialSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact77 fact106 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact108 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact109 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact62 fact108 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact110 : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact111 : TopologyByExample.RadialSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact75 fact110 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact112 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h238 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h235 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic30 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact91 fact112 h238
    exact h235
private theorem fact114 : SeqCompactSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact78 fact113 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact115 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic106 _ _ _ Shared03.fact70 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact116 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogic21 _ _ fact87 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact117 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic103 _ _ _ Shared03.fact50 fact116 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact118 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact119 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact120 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact121 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic31 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact122 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic96 _ _ _ fact121 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h258 : (CompactSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicHilbertCube := h1
      let : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube)
    have h257 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogic62 (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact90 fact91 fact102 h258
    exact h257
private theorem fact124 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact73 fact123 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h262 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h261 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact91 h262
    exact h261
private theorem fact126 : CompletelyNormalSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact46 fact125 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact127 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact128 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic96 _ _ _ fact127 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact129 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic98 _ _ _ Shared03.fact76 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic98 _ _ _ Shared03.fact81 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact131 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic98 _ _ _ Shared03.fact68 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact132 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic98 _ _ _ Shared03.fact71 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact133 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ Shared03.fact40 fact90 Shared03.fact53 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact134 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic96 _ _ _ fact96 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact135 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := by
  have h283 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) → (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicHilbertCube
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube := h1
    let : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube)
  have h282 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) := propLogic65 (PreconnectedSpace TopologyByExample.LexicographicHilbertCube) (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) fact135 fact91 fact99 h283
  exact h282
private theorem fact137 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact138 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic96 _ _ _ fact137 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact139 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic96 _ _ _ fact136 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty Circle := by
  have h289 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition141 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h291 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h291
private theorem fact142 : ¬(PreconnectedSpace (sp8)) :=
  have _h290 : Nonempty Circle := condition140
  have _h292 : Nonempty TopologyByExample.LexicographicHilbertCube := condition141
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact143 : CompactSpace (sp8) :=
  propLogic100 _ _ _ Shared03.fact40 fact90 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact144 : T2Space (sp8) :=
  propLogic100 _ _ _ Shared03.fact42 fact92 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := by
  have h300 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  exact h300
private theorem fact146 : ¬(Finite (sp3)) :=
  have _h299 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h301 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact139 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact147 : ¬(Countable (sp3)) :=
  have _h304 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h305 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact128 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact148 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h308 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h309 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact116 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact149 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic48 _ _ _ fact5 Shared01.fact124 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact150 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h314 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h315 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact146 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact151 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h318 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic15 _ _ fact9 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact152 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h321 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic15 _ _ fact8 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact153 : ¬(FirstCountableTopology (sp3)) :=
  have _h324 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  propLogic15 _ _ Shared01.fact129 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact154 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic161 _ _ _ _ _ _ _ fact14 Shared01.fact131 fact15 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact155 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact156 : ¬(SequentialSpace (sp3)) :=
  have _h331 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h332 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic55 _ _ _ Shared01.fact140 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact157 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h335 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h336 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic55 _ _ _ Shared01.fact131 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact158 : SeqCompactSpace (sp3) :=
  propLogic48 _ _ _ fact23 Shared01.fact148 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact159 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h341 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h342 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic142 _ _ _ Shared01.fact135 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact160 : T2Space (sp3) :=
  propLogic48 _ _ _ fact13 Shared01.fact126 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact161 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic2 _ _ _ fact160 fact158 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact162 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h349 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic15 _ _ fact31 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact163 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h352 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h353 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic55 _ _ _ Shared01.fact142 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact164 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic51 _ _ _ _ _ _ _ _ _ Shared01.fact147 fact14 fact34 fact36 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact165 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h358 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h359 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic55 _ _ _ Shared01.fact145 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact166 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h362 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h363 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact127 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact167 : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
private theorem fact168 : ZeroDimensionalSpace (sp3) :=
  propLogic48 _ _ _ fact167 Shared01.fact120 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact169 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h368 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic15 _ _ fact42 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact170 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h371 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h372 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic55 _ _ _ Shared01.fact138 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h375 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h374 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact164 h375
  exact h374
private theorem fact172 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h377 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h378 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact133 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact173 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h381 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h382 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact134 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact174 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h385 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h386 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact125 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact175 : ¬(PreconnectedSpace (sp3)) :=
  have _h389 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h390 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic82 _ _ _ Shared01.fact122 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact176 : CompactSpace (sp3) :=
  propLogic48 _ _ _ fact21 Shared01.fact117 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact177 : ¬(Finite (sp5)) :=
  propLogic57 _ _ _ Shared01.fact139 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact178 : ¬(Countable (sp5)) :=
  propLogic57 _ _ _ Shared01.fact128 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact179 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic57 _ _ _ Shared01.fact116 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact180 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic119 _ _ _ Shared01.fact124 Shared03.fact276 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact181 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact146 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact182 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact144 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact183 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic57 _ _ _ Shared01.fact130 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact184 : ¬(FirstCountableTopology (sp5)) :=
  propLogic57 _ _ _ Shared01.fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact185 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact141 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact186 : ¬(SequentialSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact140 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact187 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact131 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact188 : TopologyByExample.RadialSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact143 Shared03.fact264 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact189 : SeqCompactSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact148 Shared03.fact267 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact190 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic120 _ _ _ Shared01.fact135 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact191 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic121 _ _ _ Shared01.fact123 Shared03.fact261 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact192 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact147 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact193 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact142 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact194 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic82 _ _ _ Shared03.fact257 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact195 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact145 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact196 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact127 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact197 : ZeroDimensionalSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact120 Shared03.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact198 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic57 _ _ _ Shared01.fact137 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact199 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact138 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact200 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared01.fact117 Shared03.fact253 Shared03.fact263 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact201 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact133 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact202 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact134 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact203 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact204 : T1Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ Shared01.fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact205 : T0Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact206 : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic110 _ _ _ Shared01.fact120 fact205 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact207 : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact208 : TotallyDisconnectedSpace (sp5) :=
  propLogic119 _ _ _ fact207 Shared03.fact273 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact209 : ¬(DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic4 _ _ Shared01.fact127 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact210 : ¬(DiscreteTopology (sp5)) :=
  propLogic57 _ _ _ fact209 («conditional_rule.sum-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact211 : ¬(PreconnectedSpace (sp5)) :=
  propLogic24 _ _ _ fact208 fact210 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact212 : CompactSpace (sp5) :=
  propLogic119 _ _ _ Shared01.fact117 Shared03.fact253 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact213 : T2Space (sp5) :=
  propLogic119 _ _ _ Shared01.fact126 Shared03.fact272 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact214 : ¬(Finite (sp4)) :=
  propLogic82 _ _ _ Shared03.fact29 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact215 : ¬(Countable (sp4)) :=
  propLogic82 _ _ _ Shared03.fact16 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact216 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic57 _ _ _ Shared01.fact116 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact217 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic119 _ _ _ Shared01.fact124 Shared03.fact39 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact219 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact220 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared03.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact221 : ¬(FirstCountableTopology (sp4)) :=
  propLogic57 _ _ _ Shared01.fact129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact222 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic57 _ _ _ Shared01.fact141 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact223 : ¬(SequentialSpace (sp4)) :=
  propLogic57 _ _ _ Shared01.fact140 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact224 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic57 _ _ _ Shared01.fact131 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact225 : TopologyByExample.RadialSpace (sp4) :=
  propLogic119 _ _ _ Shared01.fact143 Shared03.fact36 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact226 : SeqCompactSpace (sp4) :=
  propLogic119 _ _ _ Shared01.fact148 Shared03.fact38 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact227 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic142 _ _ _ Shared03.fact26 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact228 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic121 _ _ _ Shared01.fact123 Shared03.fact14 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact229 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact230 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared01.fact142 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact231 : CompletelyNormalSpace (sp4) :=
  propLogic119 _ _ _ Shared01.fact119 Shared03.fact7 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact232 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact31 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact233 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact37 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact234 : ZeroDimensionalSpace (sp4) :=
  propLogic119 _ _ _ Shared01.fact120 Shared03.fact8 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact235 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic82 _ _ _ Shared03.fact24 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact236 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact27 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact237 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic143 _ _ _ _ _ Shared01.fact117 Shared03.fact2 Shared03.fact20 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact238 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic82 _ _ _ Shared03.fact22 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact239 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared01.fact134 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact240 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared01.fact125 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h524 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h524
private theorem fact242 : ¬(PreconnectedSpace (sp4)) :=
  have _h523 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  have _h525 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition241
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact243 : CompactSpace (sp4) :=
  propLogic119 _ _ _ Shared01.fact117 Shared03.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact244 : T2Space (sp4) :=
  propLogic119 _ _ _ Shared01.fact126 Shared03.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact245 : ¬(Finite (sp2)) :=
  propLogic82 _ _ _ Shared00.fact97 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact246 : ¬(Countable (sp2)) :=
  propLogic82 _ _ _ Shared00.fact86 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact247 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic82 _ _ _ Shared00.fact74 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact248 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic119 _ _ _ fact5 Shared00.fact84 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact249 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact108 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact250 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact105 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact251 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared00.fact88 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact252 : ¬(FirstCountableTopology (sp2)) :=
  propLogic82 _ _ _ Shared00.fact87 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact253 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact99 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact254 : ¬(SequentialSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact98 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact255 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact89 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h555 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h554 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) fact20 h555
    exact h554
private theorem fact257 : TopologyByExample.RadialSpace (sp2) :=
  propLogic119 _ _ _ fact256 Shared00.fact104 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact258 : SeqCompactSpace (sp2) :=
  propLogic119 _ _ _ fact23 Shared00.fact111 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact259 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic142 _ _ _ Shared00.fact93 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h564 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h563 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact20 h564
    exact h563
private theorem fact261 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic21 _ _ fact260 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact262 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic121 _ _ _ fact261 Shared00.fact83 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact263 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact109 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact264 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact103 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact265 : CompletelyNormalSpace (sp2) :=
  propLogic119 _ _ _ fact260 Shared00.fact78 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact266 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact106 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact267 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact110 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact112 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact269 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic82 _ _ _ Shared00.fact95 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact270 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact96 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h584 : (((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      let Y : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder)))
    have h583 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic155 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact21 Shared00.fact76 fact20 Shared00.fact77 h584
    exact h583
private theorem fact272 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact91 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact273 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact92 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact274 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic82 _ _ _ Shared00.fact85 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact275 : ¬(PreconnectedSpace (sp2)) :=
  have _h592 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h593 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact276 : CompactSpace (sp2) :=
  propLogic119 _ _ _ fact21 Shared00.fact76 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact277 : T2Space (sp2) :=
  propLogic119 _ _ _ fact13 Shared00.fact79 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact278 : ¬(Finite (sp9)) :=
  propLogic57 _ _ _ Shared02.fact109 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact279 : ¬(Countable (sp9)) :=
  propLogic57 _ _ _ Shared02.fact91 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact280 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic119 _ _ _ Shared02.fact73 Shared01.fact150 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact281 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic119 _ _ _ Shared02.fact129 Shared01.fact187 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact282 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact179 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact283 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact158 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact284 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic82 _ _ _ Shared01.fact157 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact285 : FirstCountableTopology (sp9) :=
  propLogic119 _ _ _ Shared02.fact115 Shared01.fact160 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact286 : FrechetUrysohnSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact116 Shared01.fact161 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact287 : SequentialSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact121 Shared01.fact162 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact288 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact99 Shared01.fact163 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact289 : TopologyByExample.RadialSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact119 Shared01.fact182 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact290 : SeqCompactSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact108 Shared01.fact186 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact291 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact292 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic121 _ _ _ Shared02.fact86 Shared01.fact156 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact293 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact181 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact294 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact118 Shared01.fact172 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact295 : CompletelyNormalSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact78 Shared01.fact154 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact296 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact173 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact297 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic57 _ _ _ Shared02.fact120 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact298 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact183 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact299 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic57 _ _ _ Shared02.fact111 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact300 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic57 _ _ _ Shared02.fact113 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h646 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.LexicographicSquare
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))
    have h645 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic155 (CompactSpace TopologyByExample.LexicographicSquare) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared02.fact76 Shared01.fact152 Shared02.fact77 Shared01.fact153 h646
    exact h645
private theorem fact302 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact165 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact303 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact166 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact304 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic82 _ _ _ Shared01.fact159 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty (ℕ → Bool) := by
  have h654 : Nonempty (ℕ → Bool) := inferInstance
  exact h654
private theorem fact306 : ¬(PreconnectedSpace (sp9)) :=
  have _h655 : Nonempty (ℕ → Bool) := condition305
  have _h656 : Nonempty TopologyByExample.LexicographicSquare := condition80
  propLogic105 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact307 : CompactSpace (sp9) :=
  propLogic119 _ _ _ Shared02.fact76 Shared01.fact152 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact308 : T2Space (sp9) :=
  propLogic119 _ _ _ Shared02.fact105 Shared01.fact167 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact309 : ¬(Finite TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic26 _ _ fact15 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact310 : ¬(Countable TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic64 _ _ _ _ fact21 fact13 fact35 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact311 : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum :=
  propLogic84 _ _ _ _ fact21 fact13 fact34 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact312 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact313 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic11 _ _ _ fact21 fact312 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact314 : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact315 : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact316 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h679 : (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
      let : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h678 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic62 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact21 fact20 fact34 h679
    exact h678
private theorem fact318 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact319 : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact320 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic25 _ _ _ _ fact319 fact13 fact15 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
  have h688 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
  have h687 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := propLogic32 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) fact20 fact313 h688
  exact h687
private theorem fact322 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact323 : ¬(SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic3 _ _ Shared01.fact129 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact324 : ¬(SecondCountableTopology (sp7)) :=
  propLogic71 _ _ fact323 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact325 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact326 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic60 _ _ Shared01.fact144 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact327 : ¬(Countable (sp7)) :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact328 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic60 _ _ Shared01.fact116 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact329 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic49 _ _ Shared01.fact124 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact330 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic71 _ _ Shared01.fact146 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact331 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ Shared01.fact130 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact332 : ¬(FirstCountableTopology (sp7)) :=
  propLogic60 _ _ Shared01.fact129 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact333 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic71 _ _ Shared01.fact141 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact334 : ¬(SequentialSpace (sp7)) :=
  propLogic60 _ _ Shared01.fact140 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact335 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic165 _ _ _ _ Shared01.fact117 Shared01.fact126 Shared01.fact131 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact336 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic71 _ _ Shared01.fact131 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact337 : SeqCompactSpace (sp7) :=
  propLogic49 _ _ Shared01.fact148 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact338 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h721 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic13 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact339 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic60 _ _ Shared01.fact123 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact340 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic60 _ _ Shared01.fact147 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact341 : T2Space (sp7) :=
  propLogic1 _ _ Shared01.fact126 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact342 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic15 _ _ Shared01.fact147 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact343 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic8 _ _ _ fact341 fact342 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact344 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic60 _ _ Shared01.fact145 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact345 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h736 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic105 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact346 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h739 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic105 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact347 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h743 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic105 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact348 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact349 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic71 _ _ Shared01.fact139 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact350 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic71 _ _ Shared01.fact133 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact351 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic60 _ _ Shared01.fact134 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact352 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic60 _ _ Shared01.fact125 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact353 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic13 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact354 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact355 : CompactSpace (sp7) :=
  have _h759 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition145
  propLogic1 _ _ Shared01.fact117 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact356 : ¬(SecondCountableTopology (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact149 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact357 : ¬(Finite (sp0)) :=
  propLogic4 _ _ fact356 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact358 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact143 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact359 : ¬(Countable (sp0)) :=
  propLogic4 _ _ fact358 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact360 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic147 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact136 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact361 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact135 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact362 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact166 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact363 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic147 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact145 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact364 : ¬(FirstCountableTopology (sp0)) :=
  propLogic147 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact158 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact365 : FrechetUrysohnSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact141 Shared01.fact161 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact366 : SequentialSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact146 Shared01.fact162 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact367 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact147 Shared01.fact163 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact368 : TopologyByExample.RadialSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact142 Shared01.fact182 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact369 : SeqCompactSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact171 Shared01.fact186 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact370 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic169 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact162 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact371 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic150 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact140 Shared01.fact156 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact372 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact168 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact373 : TopologyByExample.HereditarilyParacompactSpace (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact137 Shared01.fact172 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact374 : CompletelyNormalSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact138 Shared01.fact154 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact375 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact163 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact376 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact170 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact169 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact378 : T2Space (sp0) :=
  propLogic148 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact134 Shared01.fact167 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact379 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic117 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact173 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact380 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic32 _ _ _ fact378 fact379 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact381 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic171 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact156 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact382 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h814 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp0)) → (FirstCountableTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp0))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp0))
  have h813 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic73 (TopologyByExample.CountablyTightSpace (sp0)) (FirstCountableTopology (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) fact367 fact364 h814
  exact h813
private theorem fact383 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact384 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic170 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared01.fact166 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact385 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic170 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared01.fact159 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact386 : PreconnectedSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact139 Shared01.fact155 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact387 : CompactSpace (sp0) :=
  propLogic151 _ _ _ _ _ Shared02.fact160 Shared01.fact170 Shared02.fact133 Shared01.fact152 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact388 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ Shared01.fact185 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact389 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ Shared01.fact158 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact390 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
private theorem fact391 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact392 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic34 _ _ _ Shared01.fact168 fact391 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
private theorem fact393 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic3 _ _ Shared01.fact157 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact394 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic5 _ _ _ Shared01.fact155 fact393 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact395 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic6 _ _ _ _ _ Shared01.fact152 Shared01.fact167 fact388 Shared01.fact156 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4))
-- 0001000000001100000000000000: product(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact2, fact3, fact4, fact6, fact7, fact10, fact11, fact12, fact17, fact18, fact19, fact16, fact24, fact25, fact27, fact32, fact33, fact37, fact38, fact39, fact40, fact43, fact44, fact45, fact46, fact47, fact48, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (12296 : Nat).testBit i.val) :=
  Core.mk_realises 12296 (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact6) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact16) (dec_true fact24) (dec_true fact25) (dec_false fact27) (dec_false fact32) (dec_false fact33) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (12296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact51, fact26⟩, realises1⟩
-- 0000000011111100110000000000: sum(fort-two-to-c, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (212736 : Nat).testBit i.val) :=
  Core.mk_realises 212736 (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact82, fact83⟩, realises25⟩
-- 0011000111111100110000000000: sum(circle, lexicographic-hilbert-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(Finite ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), @OrderTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) := ⟨fact84, fact85, fact88, fact94, fact98, fact100, fact101, fact103, fact105, fact107, fact109, fact111, fact114, fact115, fact117, fact122, fact124, fact126, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact138, fact139, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) = (fun i ↦ (212876 : Nat).testBit i.val) :=
  Core.mk_realises 212876 (dec_false fact84) (dec_false fact85) (dec_true fact88) (dec_true fact94) (dec_false fact98) (dec_false fact100) (dec_false fact101) (dec_true fact103) (dec_true fact105) (dec_true fact107) (dec_true fact109) (dec_true fact111) (dec_true fact114) (dec_true fact115) (dec_false fact117) (dec_false fact122) (dec_true fact124) (dec_true fact126) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact138) (dec_false fact139) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212876 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), inferInstance, ⟨fact143, fact144⟩, realises27⟩
-- 0001000000001100000010000000: product(lexicographic-interval-cantor, lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) := ⟨fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact155, fact156, fact157, fact154, fact158, fact159, fact161, fact162, fact163, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  Core.mk_realises 1060872 (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact154) (dec_true fact158) (dec_true fact159) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact176, fact160⟩, realises30⟩
-- 0001000000011100000010000000: sum(lexicographic-cube-kappa, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189) (dec_true fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact212, fact213⟩, realises37⟩
-- 0001000000011100010010000000: sum(lexicographic-cube-kappa, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  Core.mk_realises 1193992 (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, ⟨fact243, fact244⟩, realises54⟩
-- 0001000000011100010000010000: sum(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact257, fact258, fact259, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  Core.mk_realises 8534024 (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact276, fact277⟩, realises82⟩
-- 0011000111111100110000010000: sum(cantor-set, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  Core.mk_realises 8601484 (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact307, fact308⟩, realises84⟩
-- 0011000111111100110010010000: lexicographic-interval-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(Finite TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(Countable TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space)) := ⟨fact309, fact310, fact311, fact5, fact313, fact9, fact8, fact34, fact314, fact315, fact316, fact256, fact23, fact15, fact261, fact31, fact317, fact260, fact318, fact35, fact167, fact42, fact320, fact20, fact312, fact322, fact321, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.LexicographicIntervalCantor.Space) = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  Core.mk_realises 9650060 (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_true fact5) (dec_false fact313) (dec_false fact9) (dec_false fact8) (dec_true fact34) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_true fact256) (dec_true fact23) (dec_true fact15) (dec_false fact261) (dec_false fact31) (dec_true fact317) (dec_true fact260) (dec_false fact318) (dec_false fact35) (dec_true fact167) (dec_false fact42) (dec_false fact320) (dec_true fact20) (dec_false fact312) (dec_false fact322) (dec_false fact321) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicIntervalCantor.Space), inferInstance, ⟨fact21, fact13⟩, realises89⟩
-- 0001000000001100000000000001: uniform-cone(lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) := ⟨fact325, fact327, fact328, fact329, fact330, fact326, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact343, fact342, fact344, fact345, fact346, fact348, fact347, fact349, fact350, fact351, fact352, fact354⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  Core.mk_realises 134230024 (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact326) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact343) (dec_false fact342) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact348) (dec_false fact347) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact354)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact355, fact341⟩, realises131⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact357, fact359, fact360, fact361, fact362, fact358, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact380, fact381, fact382, fact383, fact384, fact385, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false fact357) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact358) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact387, fact378⟩, realises155⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact388, fact389, Shared01.fact150, Shared01.fact187, Shared01.fact179, Shared01.fact158, Shared01.fact157, Shared01.fact160, Shared01.fact161, Shared01.fact162, Shared01.fact163, Shared01.fact182, Shared01.fact186, fact392, Shared01.fact156, Shared01.fact181, Shared01.fact172, Shared01.fact154, Shared01.fact173, Shared01.fact184, Shared01.fact183, fact394, fact395, Shared01.fact153, Shared01.fact165, Shared01.fact166, Shared01.fact159, Shared01.fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact388) (dec_false fact389) (dec_true Shared01.fact150) (dec_true Shared01.fact187) (dec_false Shared01.fact179) (dec_false Shared01.fact158) (dec_false Shared01.fact157) (dec_true Shared01.fact160) (dec_true Shared01.fact161) (dec_true Shared01.fact162) (dec_true Shared01.fact163) (dec_true Shared01.fact182) (dec_true Shared01.fact186) (dec_true fact392) (dec_false Shared01.fact156) (dec_false Shared01.fact181) (dec_true Shared01.fact172) (dec_true Shared01.fact154) (dec_false Shared01.fact173) (dec_false Shared01.fact184) (dec_false Shared01.fact183) (dec_false fact394) (dec_false fact395) (dec_true Shared01.fact153) (dec_false Shared01.fact165) (dec_false Shared01.fact166) (dec_false Shared01.fact159) (dec_true Shared01.fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨Shared01.fact152, Shared01.fact167⟩, realises164⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
