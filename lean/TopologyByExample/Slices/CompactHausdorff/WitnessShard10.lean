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
import TopologyByExample.Theorems.PointGames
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
  propLogic87 _ _ _ Shared02.fact104 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact3 : ¬(Countable (sp1)) :=
  have _h8 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h9 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact93 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact4 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h12 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h13 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact81 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact5 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.weightAtMostContinuum
private theorem fact6 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic44 _ _ _ fact5 Shared02.fact91 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact7 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h18 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h19 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact115 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact8 : ¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicIntervalCantor.not_countableChainCondition
private theorem fact9 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact10 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  have _h24 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic58 _ _ fact9 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact11 : ¬(∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h27 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic58 _ _ fact8 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact12 : ¬(FirstCountableTopology (sp1)) :=
  have _h30 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  propLogic58 _ _ Shared02.fact94 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact13 : T2Space TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.t2Space
private theorem fact14 : T1Space TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact15 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.hasNontrivialConvergentSequence
private theorem fact16 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  propLogic159 _ _ _ _ _ _ _ fact14 Shared02.fact96 fact15 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact17 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic17 _ _ fact16 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact18 : ¬(SequentialSpace (sp1)) :=
  have _h39 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h40 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic74 _ _ _ Shared02.fact105 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact19 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h43 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h44 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic74 _ _ _ Shared02.fact96 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact20 : ∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder := TopologyByExample.LexicographicIntervalCantor.linearlyOrderable
private theorem fact21 : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.compactSpace
private theorem fact22 : CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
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
    have h47 : SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic29 (CountablyCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) fact20 fact22 h50
    exact h47
private theorem fact24 : SeqCompactSpace (sp1) :=
  propLogic44 _ _ _ fact23 Shared02.fact118 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h53 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h54 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic140 _ _ _ Shared02.fact100 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact26 : T2Space (sp1) :=
  propLogic44 _ _ _ fact13 Shared02.fact86 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact27 : ¬(TopologyByExample.ContainsBetaNat (sp1)) :=
  propLogic41 _ _ _ fact26 fact24 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact28 : SigmaCompactSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact29 : LindelofSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact30 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact31 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic25 _ _ _ fact29 fact30 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact32 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h69 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic58 _ _ fact31 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact33 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h72 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h73 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic74 _ _ _ Shared02.fact110 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact34 : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.firstCountableTopology
private theorem fact35 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_scatteredSpace
private theorem fact36 : ¬(DiscreteTopology TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic17 _ _ fact35 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact37 : ¬(CompletelyNormalSpace (sp1)) :=
  propLogic72 _ _ _ _ _ _ _ _ _ Shared02.fact116 fact14 fact34 fact36 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact38 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h80 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h81 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic74 _ _ _ Shared02.fact113 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h84 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h85 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact117 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact40 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h88 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h89 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact119 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact41 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact42 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic11 _ _ _ fact13 fact41 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact43 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h96 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic58 _ _ fact42 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact44 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h99 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h100 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic74 _ _ _ Shared02.fact103 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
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
  have h102 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) := propLogic9 (CompletelyNormalSpace (sp1)) (∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) fact37 h103
  exact h102
private theorem fact46 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h105 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h106 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact98 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact47 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h109 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h110 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact99 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact48 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h113 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h114 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic87 _ _ _ Shared02.fact92 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact49 : ¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space) := TopologyByExample.LexicographicIntervalCantor.not_preconnectedSpace
private theorem fact50 : ¬(PreconnectedSpace (sp1)) :=
  have _h117 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h118 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic76 _ _ _ fact49 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact51 : CompactSpace (sp1) :=
  propLogic44 _ _ _ fact21 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact52 : ¬(Finite (sp6)) :=
  propLogic96 _ _ _ Shared00.fact86 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact53 : ¬(Countable (sp6)) :=
  propLogic96 _ _ _ Shared00.fact78 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact54 : ¬(Cardinal.mk (sp6) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ Shared03.fact212 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact55 : ¬(TopologyByExample.WeightAtMostContinuum (sp6)) :=
  propLogic96 _ _ _ Shared03.fact211 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact56 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic96 _ _ _ Shared00.fact95 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact57 : ¬(TopologicalSpace.SeparableSpace (sp6)) :=
  propLogic96 _ _ _ Shared03.fact252 («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact58 : ¬(∀ S : Set (Set (sp6)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic96 _ _ _ Shared03.fact253 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact59 : ¬(FirstCountableTopology (sp6)) :=
  propLogic96 _ _ _ Shared03.fact222 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact60 : FrechetUrysohnSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact258 Shared01.fact228 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact61 : SequentialSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact259 Shared01.fact229 («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact62 : TopologyByExample.CountablyTightSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact260 Shared01.fact230 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact63 : TopologyByExample.RadialSpace (sp6) :=
  propLogic98 _ _ _ Shared00.fact97 Shared01.fact250 («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact64 : SeqCompactSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact243 Shared01.fact254 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence (sp6) :=
  propLogic104 _ _ _ Shared00.fact89 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact66 : ¬(TopologyByExample.ContainsBetaNat (sp6)) :=
  propLogic101 _ _ _ Shared02.fact329 Shared01.fact223 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact67 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic96 _ _ _ Shared03.fact223 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact68 : TopologyByExample.HereditarilyParacompactSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact278 Shared01.fact238 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact69 : CompletelyNormalSpace (sp6) :=
  propLogic98 _ _ _ Shared02.fact328 Shared01.fact221 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact70 : ¬(TopologyByExample.HereditarilySeparableSpace (sp6)) :=
  propLogic96 _ _ _ Shared03.fact265 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact71 : ¬(TopologyByExample.ScatteredSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact252 («conditional_rule.sum-scattered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact251 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact73 : ¬(ExtremallyDisconnected (sp6)) :=
  propLogic96 _ _ _ Shared00.fact88 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact74 : ¬(TopologyByExample.FSpace (sp6)) :=
  propLogic96 _ _ _ Shared00.fact90 («conditional_rule.sum-f-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact75 : ¬(∃ o : LinearOrder (sp6), @OrderTopology (sp6) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact209 Shared01.fact219 Shared03.fact267 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact76 : ¬(TopologyByExample.DyadicSpace (sp6)) :=
  propLogic96 _ _ _ Shared00.fact84 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact77 : ¬(TopologyByExample.EberleinCompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact232 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact78 : ¬(TopologyByExample.CorsonCompactSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact225 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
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
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact82 : CompactSpace (sp6) :=
  propLogic98 _ _ _ Shared03.fact209 Shared01.fact219 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact83 : T2Space (sp6) :=
  propLogic98 _ _ _ Shared03.fact210 Shared01.fact233 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact84 : ¬(Finite (sp8)) :=
  propLogic96 _ _ _ Shared03.fact138 («conditional_rule.sum-finite» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact85 : ¬(Countable (sp8)) :=
  propLogic96 _ _ _ Shared03.fact125 («conditional_rule.sum-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact86 : Cardinal.mk TopologyByExample.LexicographicHilbertCube = Cardinal.continuum := TopologyByExample.LexicographicHilbertCube.cardinality_continuum
private theorem fact87 : Cardinal.mk TopologyByExample.LexicographicHilbertCube ≤ Cardinal.continuum :=
  propLogic0 _ _ fact86 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h1 := h1))
private theorem fact88 : Cardinal.mk (sp8) ≤ Cardinal.continuum :=
  propLogic98 _ _ _ Shared03.fact113 fact87 («conditional_rule.sum-cardinality-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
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
    have h199 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact89 h200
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
    have h198 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact91 h201
    exact h198
private theorem fact93 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicHilbertCube :=
  propLogic24 _ _ _ _ fact90 fact92 fact87 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)) (h3 := h3))
private theorem fact94 : TopologyByExample.WeightAtMostContinuum (sp8) :=
  propLogic98 _ _ _ Shared03.fact149 fact93 («conditional_rule.sum-weight-at-most-c» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact95 : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.ProximalSpace.not_lex_cube
private theorem fact96 : ¬(TopologicalSpace.PseudoMetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact95 (fun _ ↦ «conditional_rule.pseudometrizable-implies-proximal» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact97 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic17 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact98 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic94 _ _ _ fact97 («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact99 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
private theorem fact100 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact99 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact101 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic94 _ _ _ fact100 («conditional_rule.sum-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact102 : ¬(∀ S : Set (Set (sp8)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic94 _ _ _ fact99 («conditional_rule.sum-countable-chain-condition» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact103 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
private theorem fact104 : FirstCountableTopology (sp8) :=
  propLogic98 _ _ _ Shared03.fact112 fact103 («conditional_rule.sum-first-countable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact105 : FrechetUrysohnSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact106 : FrechetUrysohnSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact141 fact105 («conditional_rule.sum-frechet-urysohn» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact107 : SequentialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact108 : SequentialSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact146 fact107 («conditional_rule.sum-sequential» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact109 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact110 : TopologyByExample.CountablyTightSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact131 fact109 («conditional_rule.sum-countable-tightness» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact111 : TopologyByExample.RadialSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact112 : TopologyByExample.RadialSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact144 fact111 («conditional_rule.sum-radial» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact113 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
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
    have h235 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic29 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact91 fact113 h238
    exact h235
private theorem fact115 : SeqCompactSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact147 fact114 («conditional_rule.sum-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact116 : TopologyByExample.HasNontrivialConvergentSequence (sp8) :=
  propLogic104 _ _ _ Shared03.fact139 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact117 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicHilbertCube) :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact118 : ¬(TopologyByExample.ContainsBetaNat (sp8)) :=
  propLogic101 _ _ _ Shared03.fact119 fact117 («conditional_rule.sum-contains-beta-nat» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact119 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact120 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact121 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact122 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic25 _ _ _ fact120 fact121 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact123 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic94 _ _ _ fact122 («conditional_rule.sum-perfectly-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := by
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
    have h257 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube := propLogic45 (CompactSpace TopologyByExample.LexicographicHilbertCube) (FirstCountableTopology TopologyByExample.LexicographicHilbertCube) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact90 fact91 fact103 h258
    exact h257
private theorem fact125 : TopologyByExample.HereditarilyParacompactSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact142 fact124 («conditional_rule.sum-hereditarily-paracompact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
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
private theorem fact127 : CompletelyNormalSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact115 fact126 («conditional_rule.sum-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact128 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic17 _ _ fact100 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact129 : ¬(TopologyByExample.HereditarilySeparableSpace (sp8)) :=
  propLogic94 _ _ _ fact128 («conditional_rule.sum-hereditarily-separable» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact130 : ¬(TopologyByExample.ScatteredSpace (sp8)) :=
  propLogic96 _ _ _ Shared03.fact145 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact131 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic96 _ _ _ Shared03.fact150 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact132 : ¬(ExtremallyDisconnected (sp8)) :=
  propLogic96 _ _ _ Shared03.fact137 («conditional_rule.sum-extremally-disconnected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact133 : ¬(TopologyByExample.FSpace (sp8)) :=
  propLogic96 _ _ _ Shared03.fact140 («conditional_rule.sum-f-space» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact134 : ¬(∃ o : LinearOrder (sp8), @OrderTopology (sp8) _ o.toPreorder) :=
  propLogic115 _ _ _ _ _ Shared03.fact109 fact90 Shared03.fact122 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact135 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact99 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact136 : ¬(TopologyByExample.DyadicSpace (sp8)) :=
  propLogic94 _ _ _ fact135 («conditional_rule.sum-dyadic» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact137 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic17 _ _ fact95 (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact138 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact137 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact139 : ¬(TopologyByExample.EberleinCompactSpace (sp8)) :=
  propLogic94 _ _ _ fact138 («conditional_rule.sum-eberlein-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact140 : ¬(TopologyByExample.CorsonCompactSpace (sp8)) :=
  propLogic94 _ _ _ fact137 («conditional_rule.sum-corson-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition141 : Nonempty Circle := by
  have h291 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition142 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h293 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h293
private theorem fact143 : ¬(PreconnectedSpace (sp8)) :=
  have _h292 : Nonempty Circle := condition141
  have _h294 : Nonempty TopologyByExample.LexicographicHilbertCube := condition142
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact144 : CompactSpace (sp8) :=
  propLogic98 _ _ _ Shared03.fact109 fact90 («conditional_rule.sum-compact» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
private theorem fact145 : T2Space (sp8) :=
  propLogic98 _ _ _ Shared03.fact111 fact92 («conditional_rule.sum-t2» (X := (Circle)) (Y := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition146 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := by
  have h302 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.nonempty
  exact h302
private theorem fact147 : ¬(Finite (sp3)) :=
  have _h301 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h303 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact203 («conditional_rule.product-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact148 : ¬(Countable (sp3)) :=
  have _h306 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h307 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact192 («conditional_rule.product-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact149 : ¬(Cardinal.mk (sp3) ≤ Cardinal.continuum) :=
  have _h310 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h311 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact180 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact150 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic44 _ _ _ fact5 Shared00.fact188 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact151 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h316 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h317 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact210 («conditional_rule.product-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact152 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h320 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic58 _ _ fact9 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact153 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h323 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic58 _ _ fact8 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact154 : ¬(FirstCountableTopology (sp3)) :=
  have _h326 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  propLogic58 _ _ Shared00.fact193 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact155 : ¬(TopologyByExample.RadialSpace (sp3)) :=
  propLogic159 _ _ _ _ _ _ _ fact14 Shared00.fact195 fact15 («conditional_rule.product-not-radial-non-countably-tight-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact156 : ¬(FrechetUrysohnSpace (sp3)) :=
  propLogic17 _ _ fact155 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact157 : ¬(SequentialSpace (sp3)) :=
  have _h333 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h334 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic74 _ _ _ Shared00.fact204 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact158 : ¬(TopologyByExample.CountablyTightSpace (sp3)) :=
  have _h337 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h338 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic74 _ _ _ Shared00.fact195 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact159 : SeqCompactSpace (sp3) :=
  propLogic44 _ _ _ fact23 Shared00.fact212 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact160 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h343 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h344 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic140 _ _ _ Shared00.fact199 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact161 : T2Space (sp3) :=
  propLogic44 _ _ _ fact13 Shared00.fact190 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact162 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic41 _ _ _ fact161 fact159 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact163 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h351 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic58 _ _ fact31 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact164 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h354 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h355 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic74 _ _ _ Shared00.fact206 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact165 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic72 _ _ _ _ _ _ _ _ _ Shared00.fact211 fact14 fact34 fact36 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact166 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h360 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h361 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic74 _ _ _ Shared00.fact209 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact167 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h364 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h365 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact191 («conditional_rule.product-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact168 : ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space := TopologyByExample.LexicographicIntervalCantor.zeroDimensionalSpace
private theorem fact169 : ZeroDimensionalSpace (sp3) :=
  propLogic44 _ _ _ fact168 Shared00.fact184 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact170 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h370 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic58 _ _ fact42 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact171 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h373 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h374 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic74 _ _ _ Shared00.fact202 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := by
  have h377 : (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) → (CompletelyNormalSpace (sp3)) := by
    clear * -
    let X : Type _ := sp3
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (sp3))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (sp3))
  have h376 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) := propLogic9 (CompletelyNormalSpace (sp3)) (∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) fact165 h377
  exact h376
private theorem fact173 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h379 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h380 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact197 («conditional_rule.product-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact174 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h383 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h384 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact198 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact175 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h387 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h388 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact189 («conditional_rule.product-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact176 : ¬(PreconnectedSpace (sp3)) :=
  have _h391 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h392 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic87 _ _ _ Shared00.fact186 («conditional_rule.product-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact177 : CompactSpace (sp3) :=
  propLogic44 _ _ _ fact21 Shared00.fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact178 : ¬(Finite (sp5)) :=
  propLogic76 _ _ _ Shared00.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact179 : ¬(Countable (sp5)) :=
  propLogic76 _ _ _ Shared00.fact192 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact180 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  propLogic76 _ _ _ Shared00.fact180 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact181 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic117 _ _ _ Shared00.fact188 Shared01.fact279 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact182 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact210 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact183 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact208 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact184 : ¬(∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic76 _ _ _ Shared00.fact194 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact185 : ¬(FirstCountableTopology (sp5)) :=
  propLogic76 _ _ _ Shared00.fact193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact186 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact205 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact187 : ¬(SequentialSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact204 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact188 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact189 : TopologyByExample.RadialSpace (sp5) :=
  propLogic117 _ _ _ Shared00.fact207 Shared01.fact267 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact190 : SeqCompactSpace (sp5) :=
  propLogic117 _ _ _ Shared00.fact212 Shared01.fact270 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact191 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  propLogic118 _ _ _ Shared00.fact199 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact192 : ¬(TopologyByExample.ContainsBetaNat (sp5)) :=
  propLogic119 _ _ _ Shared00.fact187 Shared01.fact264 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact193 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact211 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact194 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact206 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact195 : ¬(CompletelyNormalSpace (sp5)) :=
  propLogic87 _ _ _ Shared01.fact260 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact196 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact209 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact197 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact191 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact198 : ZeroDimensionalSpace (sp5) :=
  propLogic117 _ _ _ Shared00.fact184 Shared01.fact283 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact199 : ¬(ExtremallyDisconnected (sp5)) :=
  propLogic76 _ _ _ Shared00.fact201 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact200 : ¬(TopologyByExample.FSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact202 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact201 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared00.fact181 Shared01.fact256 Shared01.fact266 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact202 : ¬(TopologyByExample.DyadicSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact197 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact203 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact198 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact204 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  propLogic76 _ _ _ Shared00.fact189 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact205 : T1Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ Shared00.fact190 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact206 : T0Space TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact207 : TotallySeparatedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic108 _ _ _ Shared00.fact184 fact206 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact208 : TotallyDisconnectedSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact209 : TotallyDisconnectedSpace (sp5) :=
  propLogic117 _ _ _ fact208 Shared01.fact276 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact210 : ¬(DiscreteTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic17 _ _ Shared00.fact191 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact211 : ¬(DiscreteTopology (sp5)) :=
  propLogic76 _ _ _ fact210 («conditional_rule.sum-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact212 : ¬(PreconnectedSpace (sp5)) :=
  propLogic11 _ _ _ fact209 fact211 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp5)))
private theorem fact213 : CompactSpace (sp5) :=
  propLogic117 _ _ _ Shared00.fact181 Shared01.fact256 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact214 : T2Space (sp5) :=
  propLogic117 _ _ _ Shared00.fact190 Shared01.fact275 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (OnePoint TopologyByExample.RationalSequence)))
private theorem fact215 : ¬(Finite (sp4)) :=
  propLogic87 _ _ _ Shared01.fact29 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact216 : ¬(Countable (sp4)) :=
  propLogic87 _ _ _ Shared01.fact16 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact217 : ¬(Cardinal.mk (sp4) ≤ Cardinal.continuum) :=
  propLogic76 _ _ _ Shared00.fact180 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact218 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic117 _ _ _ Shared00.fact188 Shared01.fact39 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact219 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact34 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact220 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact15 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact221 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared01.fact10 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact222 : ¬(FirstCountableTopology (sp4)) :=
  propLogic76 _ _ _ Shared00.fact193 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact223 : ¬(FrechetUrysohnSpace (sp4)) :=
  propLogic76 _ _ _ Shared00.fact205 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact224 : ¬(SequentialSpace (sp4)) :=
  propLogic76 _ _ _ Shared00.fact204 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact225 : ¬(TopologyByExample.CountablyTightSpace (sp4)) :=
  propLogic76 _ _ _ Shared00.fact195 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact226 : TopologyByExample.RadialSpace (sp4) :=
  propLogic117 _ _ _ Shared00.fact207 Shared01.fact36 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact227 : SeqCompactSpace (sp4) :=
  propLogic117 _ _ _ Shared00.fact212 Shared01.fact38 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact228 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic140 _ _ _ Shared01.fact26 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact229 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic119 _ _ _ Shared00.fact187 Shared01.fact14 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact230 : ¬(PerfectlyNormalSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact35 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact231 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  propLogic76 _ _ _ Shared00.fact206 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact232 : CompletelyNormalSpace (sp4) :=
  propLogic117 _ _ _ Shared00.fact183 Shared01.fact7 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact233 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact31 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact234 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact37 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact235 : ZeroDimensionalSpace (sp4) :=
  propLogic117 _ _ _ Shared00.fact184 Shared01.fact8 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact236 : ¬(ExtremallyDisconnected (sp4)) :=
  propLogic87 _ _ _ Shared01.fact24 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact237 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact27 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact238 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic141 _ _ _ _ _ Shared00.fact181 Shared01.fact2 Shared01.fact20 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact239 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic87 _ _ _ Shared01.fact22 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact240 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic76 _ _ _ Shared00.fact198 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact241 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic76 _ _ _ Shared00.fact189 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition242 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h526 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h526
private theorem fact243 : ¬(PreconnectedSpace (sp4)) :=
  have _h525 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  have _h527 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition242
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact244 : CompactSpace (sp4) :=
  propLogic117 _ _ _ Shared00.fact181 Shared01.fact2 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact245 : T2Space (sp4) :=
  propLogic117 _ _ _ Shared00.fact190 Shared01.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact246 : ¬(Finite (sp2)) :=
  propLogic87 _ _ _ Shared02.fact104 («conditional_rule.sum-finite» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact247 : ¬(Countable (sp2)) :=
  propLogic87 _ _ _ Shared02.fact93 («conditional_rule.sum-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact248 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic87 _ _ _ Shared02.fact81 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact249 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic117 _ _ _ fact5 Shared02.fact91 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact250 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact115 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact251 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact112 («conditional_rule.sum-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact252 : ¬(∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared02.fact95 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact253 : ¬(FirstCountableTopology (sp2)) :=
  propLogic87 _ _ _ Shared02.fact94 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact254 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact106 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact255 : ¬(SequentialSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact105 («conditional_rule.sum-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact256 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact96 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h557 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h556 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) fact20 h557
    exact h556
private theorem fact258 : TopologyByExample.RadialSpace (sp2) :=
  propLogic117 _ _ _ fact257 Shared02.fact111 («conditional_rule.sum-radial» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact259 : SeqCompactSpace (sp2) :=
  propLogic117 _ _ _ fact23 Shared02.fact118 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact260 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic140 _ _ _ Shared02.fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h566 : (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h565 : CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact20 h566
    exact h565
private theorem fact262 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic5 _ _ fact261 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact263 : ¬(TopologyByExample.ContainsBetaNat (sp2)) :=
  propLogic119 _ _ _ fact262 Shared02.fact90 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact264 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact116 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact265 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact110 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact266 : CompletelyNormalSpace (sp2) :=
  propLogic117 _ _ _ fact261 Shared02.fact85 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact267 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact113 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact268 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact117 («conditional_rule.sum-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact269 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact119 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact270 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic87 _ _ _ Shared02.fact102 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact271 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact103 («conditional_rule.sum-f-space» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h586 : (((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder))) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      let Y : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder)) ∧ ((CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder)))
    have h585 : ∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder := propLogic153 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact21 Shared02.fact83 fact20 Shared02.fact84 h586
    exact h585
private theorem fact273 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact98 («conditional_rule.sum-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact274 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact99 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact275 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic87 _ _ _ Shared02.fact92 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact276 : ¬(PreconnectedSpace (sp2)) :=
  have _h594 : Nonempty TopologyByExample.LexicographicIntervalCantor.Space := condition0
  have _h595 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition1
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact277 : CompactSpace (sp2) :=
  propLogic117 _ _ _ fact21 Shared02.fact83 («conditional_rule.sum-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact278 : T2Space (sp2) :=
  propLogic117 _ _ _ fact13 Shared02.fact86 («conditional_rule.sum-t2» (X := (TopologyByExample.LexicographicIntervalCantor.Space)) (Y := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
private theorem fact279 : ¬(Finite (sp9)) :=
  propLogic76 _ _ _ Shared00.fact37 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact280 : ¬(Countable (sp9)) :=
  propLogic76 _ _ _ Shared00.fact19 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact281 : Cardinal.mk (sp9) ≤ Cardinal.continuum :=
  propLogic117 _ _ _ Shared02.fact223 Shared01.fact217 («conditional_rule.sum-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact282 : TopologyByExample.WeightAtMostContinuum (sp9) :=
  propLogic117 _ _ _ Shared02.fact272 Shared01.fact255 («conditional_rule.sum-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact283 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact247 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact284 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact239 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact285 : ¬(∀ S : Set (Set (sp9)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic87 _ _ _ Shared01.fact226 («conditional_rule.sum-countable-chain-condition» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact286 : FirstCountableTopology (sp9) :=
  propLogic117 _ _ _ Shared03.fact231 Shared01.fact227 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact287 : FrechetUrysohnSpace (sp9) :=
  propLogic117 _ _ _ Shared00.fact44 Shared01.fact228 («conditional_rule.sum-frechet-urysohn» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact288 : SequentialSpace (sp9) :=
  propLogic117 _ _ _ Shared00.fact49 Shared01.fact229 («conditional_rule.sum-sequential» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact289 : TopologyByExample.CountablyTightSpace (sp9) :=
  propLogic117 _ _ _ Shared03.fact257 Shared01.fact230 («conditional_rule.sum-countable-tightness» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact290 : TopologyByExample.RadialSpace (sp9) :=
  propLogic117 _ _ _ Shared00.fact47 Shared01.fact250 («conditional_rule.sum-radial» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact291 : SeqCompactSpace (sp9) :=
  propLogic117 _ _ _ Shared03.fact241 Shared01.fact254 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact292 : TopologyByExample.HasNontrivialConvergentSequence (sp9) :=
  propLogic118 _ _ _ Shared00.fact40 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact293 : ¬(TopologyByExample.ContainsBetaNat (sp9)) :=
  propLogic119 _ _ _ Shared00.fact14 Shared01.fact223 («conditional_rule.sum-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact294 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact249 («conditional_rule.sum-perfectly-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact295 : TopologyByExample.HereditarilyParacompactSpace (sp9) :=
  propLogic117 _ _ _ Shared00.fact46 Shared01.fact238 («conditional_rule.sum-hereditarily-paracompact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact296 : CompletelyNormalSpace (sp9) :=
  propLogic117 _ _ _ Shared00.fact6 Shared01.fact221 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact297 : ¬(TopologyByExample.HereditarilySeparableSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact240 («conditional_rule.sum-hereditarily-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact298 : ¬(TopologyByExample.ScatteredSpace (sp9)) :=
  propLogic76 _ _ _ Shared03.fact271 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact251 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact300 : ¬(ExtremallyDisconnected (sp9)) :=
  propLogic76 _ _ _ Shared00.fact39 («conditional_rule.sum-extremally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact301 : ¬(TopologyByExample.FSpace (sp9)) :=
  propLogic76 _ _ _ Shared00.fact41 («conditional_rule.sum-f-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h648 : (((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ → Bool
      let Y : Type _ := TopologyByExample.LexicographicSquare
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder)) ∧ ((CompactSpace (ℕ → Bool)) → (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)))
    have h647 : ∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder := propLogic153 (CompactSpace TopologyByExample.LexicographicSquare) (CompactSpace (ℕ → Bool)) (∃ o : LinearOrder (sp9), @OrderTopology (sp9) _ o.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) Shared03.fact218 Shared01.fact219 Shared00.fact5 Shared01.fact220 h648
    exact h647
private theorem fact303 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare) :=
  propLogic9 _ _ Shared01.fact226 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact304 : ¬(TopologyByExample.DyadicSpace (sp9)) :=
  propLogic87 _ _ _ fact303 («conditional_rule.sum-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact305 : ¬(TopologyByExample.EberleinCompactSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact232 («conditional_rule.sum-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact306 : ¬(TopologyByExample.CorsonCompactSpace (sp9)) :=
  propLogic87 _ _ _ Shared01.fact225 («conditional_rule.sum-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition307 : Nonempty (ℕ → Bool) := by
  have h658 : Nonempty (ℕ → Bool) := inferInstance
  exact h658
private theorem fact308 : ¬(PreconnectedSpace (sp9)) :=
  have _h659 : Nonempty (ℕ → Bool) := condition307
  have _h660 : Nonempty TopologyByExample.LexicographicSquare := condition80
  propLogic103 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact309 : CompactSpace (sp9) :=
  propLogic117 _ _ _ Shared03.fact218 Shared01.fact219 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact310 : T2Space (sp9) :=
  propLogic117 _ _ _ Shared03.fact237 Shared01.fact233 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact311 : ¬(Finite TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic33 _ _ fact15 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact312 : ¬(Countable TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic30 _ _ _ _ fact21 fact13 fact35 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact313 : Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum :=
  propLogic50 _ _ _ _ fact21 fact13 fact34 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact314 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact315 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic18 _ _ _ fact21 fact314 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact316 : FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact317 : SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact318 : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := by
  first
  | infer_instance
  |
    have h683 : (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
      let : FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space)
    have h682 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space := propLogic45 (CompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) fact21 fact20 fact34 h683
    exact h682
private theorem fact320 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic17 _ _ fact9 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact321 : CompletelyRegularSpace TopologyByExample.LexicographicIntervalCantor.Space :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact322 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic13 _ _ _ _ fact321 fact13 fact15 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
  have h692 : (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicIntervalCantor.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)
  have h691 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) := propLogic26 (TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space) fact20 fact315 h692
  exact h691
private theorem fact324 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) :=
  propLogic9 _ _ fact323 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicIntervalCantor.Space)))
private theorem fact325 : ¬(SecondCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic9 _ _ Shared00.fact193 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact326 : ¬(SecondCountableTopology (sp7)) :=
  propLogic48 _ _ fact325 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact327 : ¬(Finite (sp7)) :=
  propLogic17 _ _ fact326 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp7)))
private theorem fact328 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic4 _ _ Shared00.fact208 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact329 : ¬(Countable (sp7)) :=
  propLogic17 _ _ fact328 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp7)))
private theorem fact330 : ¬(Cardinal.mk (sp7) ≤ Cardinal.continuum) :=
  propLogic4 _ _ Shared00.fact180 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact331 : TopologyByExample.WeightAtMostContinuum (sp7) :=
  propLogic1 _ _ Shared00.fact188 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact332 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic48 _ _ Shared00.fact210 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact333 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic4 _ _ Shared00.fact194 («conditional_rule.uniform-cone-countable-chain-condition» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact334 : ¬(FirstCountableTopology (sp7)) :=
  propLogic4 _ _ Shared00.fact193 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact335 : ¬(FrechetUrysohnSpace (sp7)) :=
  propLogic48 _ _ Shared00.fact205 («conditional_rule.uniform-cone-frechet-urysohn-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact336 : ¬(SequentialSpace (sp7)) :=
  propLogic4 _ _ Shared00.fact204 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact337 : ¬(TopologyByExample.CountablyTightSpace (sp7)) :=
  propLogic163 _ _ _ _ Shared00.fact181 Shared00.fact190 Shared00.fact195 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact338 : ¬(TopologyByExample.RadialSpace (sp7)) :=
  propLogic48 _ _ Shared00.fact195 («conditional_rule.uniform-cone-not-radial-non-countably-tight» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact339 : SeqCompactSpace (sp7) :=
  propLogic1 _ _ Shared00.fact212 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact340 : TopologyByExample.HasNontrivialConvergentSequence (sp7) :=
  have _h725 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic47 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact341 : ¬(TopologyByExample.ContainsBetaNat (sp7)) :=
  propLogic4 _ _ Shared00.fact187 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact342 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic4 _ _ Shared00.fact211 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact343 : T2Space (sp7) :=
  propLogic2 _ _ Shared00.fact190 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact344 : ¬(CompletelyNormalSpace (sp7)) :=
  propLogic58 _ _ Shared00.fact211 («conditional_rule.uniform-cone-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact345 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp7)) :=
  propLogic22 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp7)))
private theorem fact346 : ¬(TopologyByExample.HereditarilySeparableSpace (sp7)) :=
  propLogic4 _ _ Shared00.fact209 («conditional_rule.uniform-cone-hereditarily-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact347 : ¬(TopologyByExample.ScatteredSpace (sp7)) :=
  have _h740 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic103 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact348 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h743 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic103 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact349 : ¬(TopologyByExample.FSpace (sp7)) :=
  have _h747 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic103 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact350 : ¬(ExtremallyDisconnected (sp7)) :=
  propLogic17 _ _ fact349 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (sp7)))
private theorem fact351 : ¬(∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) :=
  propLogic48 _ _ Shared00.fact203 («conditional_rule.uniform-cone-not-linearly-orderable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact352 : ¬(TopologyByExample.DyadicSpace (sp7)) :=
  propLogic48 _ _ Shared00.fact197 («conditional_rule.uniform-cone-dyadic-reflection» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact353 : ¬(TopologyByExample.EberleinCompactSpace (sp7)) :=
  propLogic4 _ _ Shared00.fact198 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact354 : ¬(TopologyByExample.CorsonCompactSpace (sp7)) :=
  propLogic4 _ _ Shared00.fact189 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact355 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic47 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact356 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact357 : CompactSpace (sp7) :=
  have _h763 : Nonempty TopologyByExample.LexicographicCubeKappa.Space := condition146
  propLogic2 _ _ Shared00.fact181 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
private theorem fact358 : ¬(SecondCountableTopology (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact48 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact359 : ¬(Finite (sp0)) :=
  propLogic17 _ _ fact358 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact360 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact49 («conditional_rule.wedge-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact361 : ¬(Countable (sp0)) :=
  propLogic17 _ _ fact360 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp0)))
private theorem fact362 : ¬(Cardinal.mk (sp0) ≤ Cardinal.continuum) :=
  propLogic145 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact42 («conditional_rule.wedge-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact363 : ¬(TopologyByExample.WeightAtMostContinuum (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact41 («conditional_rule.wedge-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact364 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact72 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact365 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic145 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact52 («conditional_rule.wedge-countable-chain-condition» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact366 : ¬(FirstCountableTopology (sp0)) :=
  propLogic145 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact64 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact367 : FrechetUrysohnSpace (sp0) :=
  propLogic149 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact51 Shared01.fact228 («conditional_rule.wedge-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact368 : SequentialSpace (sp0) :=
  propLogic146 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact53 Shared01.fact229 («conditional_rule.wedge-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact369 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic149 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact54 Shared01.fact230 («conditional_rule.wedge-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact370 : TopologyByExample.RadialSpace (sp0) :=
  propLogic146 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact75 Shared01.fact250 («conditional_rule.wedge-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact371 : SeqCompactSpace (sp0) :=
  propLogic146 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact78 Shared01.fact254 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact372 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  propLogic168 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact68 («conditional_rule.wedge-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact373 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic148 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact46 Shared01.fact223 («conditional_rule.wedge-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact374 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact74 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact375 : TopologyByExample.HereditarilyParacompactSpace (sp0) :=
  propLogic146 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact43 Shared01.fact238 («conditional_rule.wedge-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact376 : CompletelyNormalSpace (sp0) :=
  propLogic149 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact44 Shared01.fact221 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact377 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact69 («conditional_rule.wedge-hereditarily-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact378 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact77 («conditional_rule.wedge-scattered» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact76 («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact380 : T2Space (sp0) :=
  propLogic146 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact40 Shared01.fact233 («conditional_rule.wedge-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact381 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic115 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact80 («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact382 : ¬(ExtremallyDisconnected (sp0)) :=
  propLogic26 _ _ _ fact380 fact381 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (sp0)))
private theorem fact383 : ¬(TopologyByExample.FSpace (sp0)) :=
  propLogic170 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact62 («conditional_rule.wedge-f-space-reflection» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := by
  have h818 : (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (sp0)) → (FirstCountableTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (sp0) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (sp0))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (sp0))
  have h817 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) := propLogic20 (TopologyByExample.CountablyTightSpace (sp0)) (FirstCountableTopology (sp0)) (∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) fact369 fact366 h818
  exact h817
private theorem fact385 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  propLogic9 _ _ fact365 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (sp0)))
private theorem fact386 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  propLogic169 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared01.fact232 («conditional_rule.wedge-eberlein-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact387 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  propLogic169 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared01.fact225 («conditional_rule.wedge-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact388 : PreconnectedSpace (sp0) :=
  propLogic149 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact45 Shared01.fact222 («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact389 : CompactSpace (sp0) :=
  propLogic149 _ _ _ _ _ Shared02.fact66 Shared01.fact236 Shared02.fact39 Shared01.fact219 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (Y := (TopologyByExample.LexicographicSquare)))
private theorem fact390 : ¬(Finite TopologyByExample.LexicographicSquare) :=
  propLogic17 _ _ Shared01.fact253 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact391 : ¬(Countable TopologyByExample.LexicographicSquare) :=
  propLogic17 _ _ Shared01.fact239 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact392 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.LexicographicSquare.not_totallyPathDisconnectedSpace
private theorem fact393 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicSquare) :=
  propLogic17 _ _ fact392 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact394 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare :=
  propLogic27 _ _ _ Shared01.fact234 fact393 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
private theorem fact395 : ¬(PreirreducibleSpace TopologyByExample.LexicographicSquare) :=
  propLogic9 _ _ Shared01.fact226 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact396 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare) :=
  propLogic21 _ _ _ Shared01.fact222 fact395 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.LexicographicSquare)))
private theorem fact397 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare) :=
  propLogic23 _ _ _ _ _ Shared01.fact219 Shared01.fact233 fact390 Shared01.fact223 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.LexicographicSquare)) (h4 := h4))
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
theorem witness27 : (¬(Finite ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(Countable ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (Cardinal.mk ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologicalSpace.SeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∀ S : Set (Set ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (FrechetUrysohnSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SequentialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.CountablyTightSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.RadialSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (SeqCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.ContainsBetaNat ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PerfectlyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (CompletelyNormalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ZeroDimensionalSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(ExtremallyDisconnected ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.FSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(∃ o : LinearOrder ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), @OrderTopology ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)))) := ⟨fact84, fact85, fact88, fact94, fact98, fact101, fact102, fact104, fact106, fact108, fact110, fact112, fact115, fact116, fact118, fact123, fact125, fact127, fact129, fact130, fact131, fact132, fact133, fact134, fact136, fact139, fact140, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)) = (fun i ↦ (212876 : Nat).testBit i.val) :=
  Core.mk_realises 212876 (dec_false fact84) (dec_false fact85) (dec_true fact88) (dec_true fact94) (dec_false fact98) (dec_false fact101) (dec_false fact102) (dec_true fact104) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_true fact112) (dec_true fact115) (dec_true fact116) (dec_false fact118) (dec_false fact123) (dec_true fact125) (dec_true fact127) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact139) (dec_false fact140) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212876 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (TopologyByExample.LexicographicHilbertCube)), inferInstance, ⟨fact144, fact145⟩, realises27⟩
-- 0001000000001100000010000000: product(lexicographic-interval-cantor, lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact156, fact157, fact158, fact155, fact159, fact160, fact162, fact163, fact164, fact165, fact166, fact167, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  Core.mk_realises 1060872 (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact155) (dec_true fact159) (dec_true fact160) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) × (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact177, fact161⟩, realises30⟩
-- 0001000000011100000010000000: sum(lexicographic-cube-kappa, rational-sequence-compactification)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)))) := ⟨fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)) = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  Core.mk_realises 1062920 (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (OnePoint TopologyByExample.RationalSequence)), inferInstance, ⟨fact213, fact214⟩, realises37⟩
-- 0001000000011100010010000000: sum(lexicographic-cube-kappa, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(Finite ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), @OrderTopology ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  Core.mk_realises 1193992 (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1193992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicCubeKappa.Space) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, ⟨fact244, fact245⟩, realises54⟩
-- 0001000000011100010000010000: sum(lexicographic-interval-cantor, connected-lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(Finite ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Countable ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (SeqCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (CompletelyNormalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (∃ o : LinearOrder ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), @OrderTopology ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))) := ⟨fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact258, fact259, fact260, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  Core.mk_realises 8534024 (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8534024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LexicographicIntervalCantor.Space) ⊕ (TopologyByExample.ConnectedLexicographicCubeKappa.Space)), inferInstance, ⟨fact277, fact278⟩, realises82⟩
-- 0011000111111100110000010000: sum(cantor-set, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (∃ o : LinearOrder ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), @OrderTopology ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)))) := ⟨fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact304, fact305, fact306, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)) = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  Core.mk_realises 8601484 (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8601484 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact309, fact310⟩, realises84⟩
-- 0011000111111100110010010000: lexicographic-interval-cantor
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(Finite TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(Countable TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (Cardinal.mk TopologyByExample.LexicographicIntervalCantor.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicIntervalCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicIntervalCantor.Space) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SequentialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (SeqCompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.LexicographicIntervalCantor.Space) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicIntervalCantor.Space, @OrderTopology TopologyByExample.LexicographicIntervalCantor.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicIntervalCantor.Space)) ∧ (¬(PreconnectedSpace TopologyByExample.LexicographicIntervalCantor.Space)) := ⟨fact311, fact312, fact313, fact5, fact315, fact9, fact8, fact34, fact316, fact317, fact318, fact257, fact23, fact15, fact262, fact31, fact319, fact261, fact320, fact35, fact168, fact42, fact322, fact20, fact314, fact324, fact323, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.LexicographicIntervalCantor.Space) = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  Core.mk_realises 9650060 (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact5) (dec_false fact315) (dec_false fact9) (dec_false fact8) (dec_true fact34) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_true fact257) (dec_true fact23) (dec_true fact15) (dec_false fact262) (dec_false fact31) (dec_true fact319) (dec_true fact261) (dec_false fact320) (dec_false fact35) (dec_true fact168) (dec_false fact42) (dec_false fact322) (dec_true fact20) (dec_false fact314) (dec_false fact324) (dec_false fact323) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (9650060 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicIntervalCantor.Space), inferInstance, ⟨fact21, fact13⟩, realises89⟩
-- 0001000000001100000000000001: uniform-cone(lexicographic-cube-kappa)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(Finite (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Countable (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), @OrderTopology (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space))) := ⟨fact327, fact329, fact330, fact331, fact332, fact328, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact345, fact344, fact346, fact347, fact348, fact350, fact349, fact351, fact352, fact353, fact354, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow (TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)) = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  Core.mk_realises 134230024 (dec_false fact327) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact328) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact345) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact350) (dec_false fact349) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134230024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UniformCone (TopologyByExample.LexicographicCubeKappa.Space)), inferInstance, ⟨fact357, fact343⟩, realises131⟩
-- 0000000011111100110000000001: wedge(compact-supercontinuum-star, lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(Finite (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Countable (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(Cardinal.mk (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) ≤ Cardinal.continuum)) ∧ (¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∀ S : Set (Set (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SequentialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(ExtremallyDisconnected (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(∃ o : LinearOrder (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), @OrderTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare))) := ⟨fact359, fact361, fact362, fact363, fact364, fact360, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact382, fact383, fact384, fact385, fact386, fact387, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)) = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  Core.mk_realises 134430464 (dec_false fact359) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact360) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134430464 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedPointWedge (TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.LexicographicSquare)), inferInstance, ⟨fact389, fact380⟩, realises155⟩
-- 0011000111111100110000010001: lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(Finite TopologyByExample.LexicographicSquare)) ∧ (¬(Countable TopologyByExample.LexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.LexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.LexicographicSquare) ∧ (SequentialSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.LexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) ∧ (CompletelyNormalSpace TopologyByExample.LexicographicSquare) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.LexicographicSquare)) ∧ (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.LexicographicSquare) := ⟨fact390, fact391, Shared01.fact217, Shared01.fact255, Shared01.fact247, Shared01.fact239, Shared01.fact226, Shared01.fact227, Shared01.fact228, Shared01.fact229, Shared01.fact230, Shared01.fact250, Shared01.fact254, fact394, Shared01.fact223, Shared01.fact249, Shared01.fact238, Shared01.fact221, Shared01.fact240, Shared01.fact252, Shared01.fact251, fact396, fact397, Shared01.fact220, fact303, Shared01.fact232, Shared01.fact225, Shared01.fact222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow (TopologyByExample.LexicographicSquare) = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  Core.mk_realises 142819212 (dec_false fact390) (dec_false fact391) (dec_true Shared01.fact217) (dec_true Shared01.fact255) (dec_false Shared01.fact247) (dec_false Shared01.fact239) (dec_false Shared01.fact226) (dec_true Shared01.fact227) (dec_true Shared01.fact228) (dec_true Shared01.fact229) (dec_true Shared01.fact230) (dec_true Shared01.fact250) (dec_true Shared01.fact254) (dec_true fact394) (dec_false Shared01.fact223) (dec_false Shared01.fact249) (dec_true Shared01.fact238) (dec_true Shared01.fact221) (dec_false Shared01.fact240) (dec_false Shared01.fact252) (dec_false Shared01.fact251) (dec_false fact396) (dec_false fact397) (dec_true Shared01.fact220) (dec_false fact303) (dec_false Shared01.fact232) (dec_false Shared01.fact225) (dec_true Shared01.fact222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142819212 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LexicographicSquare), inferInstance, ⟨Shared01.fact219, Shared01.fact233⟩, realises164⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
