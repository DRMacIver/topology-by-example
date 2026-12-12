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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty (ℕ → Bool) := by
  have h2 : Nonempty (ℕ → Bool) := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h4 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h4
private theorem fact2 : ¬(Finite (sp3)) :=
  have _h3 : Nonempty (ℕ → Bool) := condition0
  have _h5 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic44 _ _ _ Shared03.fact37 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3 : ¬(Countable (sp3)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition0
  have _h9 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic44 _ _ _ Shared03.fact19 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem fact5 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic0 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic37 _ _ _ Shared03.fact1 fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem fact7 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem fact8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic27 _ _ _ fact7 fact5 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic37 _ _ _ Shared02.fact276 fact8 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact10 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem fact11 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact12 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact13 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h24 : Nonempty (ℕ → Bool) := condition0
  have _h25 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ _ fact12 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact14 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem fact15 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h28 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact14 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact16 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact17 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h31 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact16 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact18 : FirstCountableTopology (sp3) :=
  propLogic37 _ _ _ Shared02.fact242 fact7 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact19 : FrechetUrysohnSpace (sp3) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact20 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact21 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact22 : SequentialSpace (sp3) :=
  propLogic45 _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact32 Shared02.fact242 fact21 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact23 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact24 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic40 _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact32 Shared03.fact26 fact23 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25 : TopologyByExample.RadialSpace (sp3) :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact26 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem fact27 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact28 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic27 _ _ _ fact21 fact27 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact29 : SeqCompactSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact36 fact28 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact30 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h56 : Nonempty (ℕ → Bool) := condition0
  have _h57 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic121 _ _ _ Shared03.fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact31 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic41 _ _ fact24 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp3)))
private theorem fact32 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h62 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact11 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact33 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact34 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic29 _ _ _ fact33 fact10 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact35 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h67 : Nonempty (ℕ → Bool) := condition0
  have _h68 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic42 _ _ _ fact34 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact36 : ¬(CompletelyNormalSpace (sp3)) :=
  have _h71 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact10 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact37 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact38 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h76 : Nonempty (ℕ → Bool) := condition0
  have _h77 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic42 _ _ _ fact37 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact39 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h80 : Nonempty (ℕ → Bool) := condition0
  have _h81 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic44 _ _ _ Shared03.fact57 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact40 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem fact41 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact42 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic21 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact43 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h86 : Nonempty (ℕ → Bool) := condition0
  have _h87 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ _ fact42 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact44 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h90 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic10 _ _ Shared00.fact34 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact45 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h93 : Nonempty (ℕ → Bool) := condition0
  have _h94 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic167 _ _ _ Shared00.fact35 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h98 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h97 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact10 h98
  exact h97
private theorem fact47 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h99 : Nonempty (ℕ → Bool) := condition0
  have _h100 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic43 _ _ _ _ _ fact26 fact46 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact48 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ fact16 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact49 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h105 : Nonempty (ℕ → Bool) := condition0
  have _h106 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ _ fact48 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact50 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact51 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ fact50 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h111 : Nonempty (ℕ → Bool) := condition0
  have _h112 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ _ fact51 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact53 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h115 : Nonempty (ℕ → Bool) := condition0
  have _h116 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ _ fact50 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact54 : ¬(PreconnectedSpace (sp3)) :=
  have _h119 : Nonempty (ℕ → Bool) := condition0
  have _h120 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic44 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact55 : CompactSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact5 fact26 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact56 : T2Space (sp3) :=
  propLogic37 _ _ _ Shared03.fact32 fact33 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact57 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
private theorem fact58 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
private theorem fact59 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact60 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact61 : ¬(Finite (sp2)) :=
  propLogic100 _ _ _ fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact62 : ¬(Countable (sp2)) :=
  propLogic100 _ _ _ fact59 («conditional_rule.sum-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact63 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
private theorem fact64 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic85 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact65 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic100 _ _ _ fact64 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact66 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
private theorem fact67 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
private theorem fact68 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact69 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic24 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact70 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic27 _ _ _ fact66 fact69 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact71 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic102 _ _ _ fact70 Shared02.fact132 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact72 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
private theorem fact73 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact72 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact74 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic100 _ _ _ fact74 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic102 _ _ _ fact66 Shared02.fact99 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact77 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
private theorem fact78 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic102 _ _ _ fact77 Shared02.fact105 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact79 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
private theorem fact80 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic83 _ _ _ _ fact57 fact79 fact64 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact81 : ¬(FirstCountableTopology (sp2)) :=
  propLogic100 _ _ _ fact80 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact82 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic86 _ _ _ _ fact57 fact67 fact58 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact83 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact82 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)))
private theorem fact84 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic100 _ _ _ fact83 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact85 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic64 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact86 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact85 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact87 : ¬(SequentialSpace (sp2)) :=
  propLogic100 _ _ _ fact86 («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact88 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic100 _ _ _ fact85 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact89 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic100 _ _ _ fact82 («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact90 : ¬(SeqCompactSpace (sp2)) :=
  propLogic100 _ _ _ fact58 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
private theorem fact92 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic50 _ _ _ fact91 fact60 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic107 _ _ _ fact92 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact94 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic107 _ _ _ fact63 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic100 _ _ _ fact73 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic29 _ _ _ fact67 fact72 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact97 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic100 _ _ _ fact96 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact98 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic100 _ _ _ fact72 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact85 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact100 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic100 _ _ _ fact99 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact101 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic100 _ _ _ fact101 («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact103 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
private theorem fact104 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact105 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact106 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact105 fact73 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact107 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic100 _ _ _ fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact108 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
private theorem fact109 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact110 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact111 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact57 fact67 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact112 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact113 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ fact111 fact112 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact114 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact113 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact115 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact110 fact114 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact116 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic100 _ _ _ fact115 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact117 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ _ fact57 fact67 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact118 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact119 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic51 _ _ _ _ fact118 fact67 fact92 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)))
private theorem fact120 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic100 _ _ _ fact119 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h238 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h237 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) fact72 h238
  exact h237
private theorem fact122 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic118 _ _ _ _ _ fact57 Shared02.fact94 fact121 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact123 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic98 _ _ _ Shared02.fact112 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact124 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact77 fact74 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact125 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic100 _ _ _ fact124 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact126 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact83 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)))
private theorem fact127 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic100 _ _ _ fact126 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty TopologyByExample.ContinuumCube := by
  have h251 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty TopologyByExample.Helly.Space := by
  have h253 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h253
private theorem fact130 : ¬(PreconnectedSpace (sp2)) :=
  have _h252 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h254 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic92 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact131 : CompactSpace (sp2) :=
  propLogic102 _ _ _ fact57 Shared02.fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact132 : T2Space (sp2) :=
  propLogic102 _ _ _ fact67 Shared02.fact114 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact133 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact134 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem fact135 : T2Space ℕ :=
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem fact136 : T1Space ℕ :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
private theorem fact137 : T1Space (OnePoint (ℕ)) :=
  propLogic70 _ _ fact136 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact138 : T1Space (sp4) :=
  propLogic37 _ _ _ Shared03.fact315 fact137 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact139 : CompactSpace (OnePoint (ℕ)) :=
  propLogic57 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact140 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact141 : T2Space (OnePoint (ℕ)) :=
  propLogic69 _ _ _ fact135 fact140 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact142 : Countable ℕ :=
  have h281 : Countable ℕ := inferInstance
  let : Countable ℕ := h281
  (by
    let X := ℕ
    let h_countable := h281
    exact (inferInstance))
private theorem fact143 : Countable (OnePoint (ℕ)) :=
  propLogic70 _ _ fact142 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact144 : ¬(Finite ℕ) :=
  have h285 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h285
  (by
    let X := ℕ
    let h_infinite := h285
    exact (Infinite.not_finite))
private theorem fact145 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic67 _ _ fact144 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact146 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic177 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact304 Shared03.fact313 Shared03.fact310 Shared03.fact329 fact139 fact141 fact143 fact145 («conditional_rule.product-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact147 : ¬(Finite (sp4)) :=
  propLogic19 _ _ _ fact138 fact146 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (sp4)))
private theorem fact148 : CompactSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact304 fact139 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact149 : T2Space (sp4) :=
  propLogic37 _ _ _ Shared03.fact313 fact141 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact150 : ¬(Countable (sp4)) :=
  propLogic16 _ _ _ _ fact148 fact149 fact146 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp4)))
private theorem fact151 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact152 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic0 _ _ fact151 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem fact153 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic70 _ _ fact152 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem fact154 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic37 _ _ _ Shared03.fact325 fact153 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))) (h1 := h1) (h2 := h2))
private theorem fact155 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem fact156 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic72 _ _ _ _ fact140 fact135 fact155 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem fact157 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic37 _ _ _ Shared00.fact130 fact156 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact158 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem fact159 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic73 _ _ _ fact158 fact140 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact160 : ZeroDimensionalSpace (sp4) :=
  propLogic37 _ _ _ Shared00.fact131 fact159 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact161 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic178 _ _ _ _ _ fact148 fact149 fact160 fact146 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (sp4)))
private theorem fact162 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact163 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic70 _ _ fact162 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact164 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact310 fact163 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact165 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h328 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h327 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic179 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact142 fact133 h328
    exact h327
private theorem fact167 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact162 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact168 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic70 _ _ fact167 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h333 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h326 : FirstCountableTopology (OnePoint (ℕ)) := propLogic111 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact166 fact168 h333
    exact h326
private theorem fact170 : FirstCountableTopology (sp4) :=
  propLogic37 _ _ _ Shared03.fact308 fact169 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact171 : FrechetUrysohnSpace (sp4) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)))
private theorem fact172 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem fact173 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic180 _ _ _ _ fact135 fact140 fact172 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact174 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic75 _ _ _ _ fact139 fact141 fact173 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem fact175 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact174 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem fact176 : SequentialSpace (sp4) :=
  propLogic45 _ _ _ _ _ _ _ _ _ Shared03.fact304 Shared03.fact313 Shared03.fact308 fact175 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact177 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem fact178 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic70 _ _ fact177 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem fact179 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
private theorem fact180 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic40 _ _ _ _ _ _ _ Shared03.fact304 Shared03.fact313 Shared00.fact109 fact179 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact181 : TopologyByExample.RadialSpace (sp4) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact182 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact183 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact184 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
private theorem fact185 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic71 _ _ fact184 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem fact186 : SeqCompactSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact347 fact185 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact187 : ¬(CompactSpace ℕ) :=
  propLogic3 _ _ _ fact133 fact144 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem fact188 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic49 _ _ fact187 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition189 : Nonempty TopologyByExample.DoubleArrow := by
  have h372 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h372
private theorem fact190 : ¬(DiscreteTopology (sp4)) :=
  have _h373 : Nonempty TopologyByExample.DoubleArrow := condition189
  propLogic10 _ _ fact188 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact191 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic26 _ _ _ fact176 fact190 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (sp4)))
private theorem fact192 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic22 _ _ _ fact138 fact191 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (sp4)) (h2 := h2))
private theorem fact193 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic41 _ _ fact180 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp4)))
private theorem fact194 : NormalSpace (OnePoint (ℕ)) :=
  propLogic66 _ _ _ _ fact135 fact140 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact195 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ _ fact143 fact137 fact194 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem fact196 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic181 _ _ _ _ _ _ _ _ fact133 fact142 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact197 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact198 : PerfectlyNormalSpace (sp4) :=
  propLogic182 _ _ _ _ _ _ _ _ Shared03.fact304 Shared03.fact313 Shared03.fact316 fact139 fact141 fact195 fact197 («conditional_rule.product-compact-perfectly-normal-second-countable-second» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact199 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact200 : ParacompactSpace (sp4) :=
  propLogic183 _ _ _ Shared03.fact304 fact199 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact201 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic24 _ _ _ fact200 fact198 (fun _ _ ↦ «conditional_rule.paracompact-perfectly-normal-implies-hereditarily-paracompact» (X := (sp4)))
private theorem fact202 : CompletelyNormalSpace (sp4) :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact203 : TopologyByExample.HereditarilySeparableSpace (sp4) :=
  propLogic184 _ _ _ _ _ Shared00.fact122 fact197 («conditional_rule.product-hereditarily-separable-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact204 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic87 _ _ _ _ _ fact148 fact149 fact170 fact150 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp4)))
private theorem fact205 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) :=
  propLogic13 _ _ _ fact185 fact145 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (ℕ))))
private theorem fact206 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic19 _ _ _ fact141 fact205 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (ℕ))))
private theorem fact207 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h406 : Nonempty TopologyByExample.DoubleArrow := condition189
  propLogic10 _ _ fact206 («conditional_rule.product-extremally-disconnected-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact208 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic66 _ _ _ _ fact135 fact140 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact209 : CompletelyRegularSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact320 fact208 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact210 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic146 _ _ _ _ fact209 fact165 fact207 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp4)) (h3 := h3))
private theorem fact211 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic18 _ _ _ fact202 fact161 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (sp4)))
private theorem fact212 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic18 _ _ _ fact165 fact161 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp4)) (h2 := h2))
private theorem fact213 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic19 _ _ _ fact164 fact161 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp4)))
private theorem fact214 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact215 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic70 _ _ fact214 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact216 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic11 _ _ _ fact215 fact137 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact217 : TotallyDisconnectedSpace (sp4) :=
  propLogic37 _ _ _ Shared00.fact128 fact216 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact218 : ¬(PreconnectedSpace (sp4)) :=
  propLogic19 _ _ _ fact217 fact190 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact219 : ¬(Finite (sp5)) :=
  have _h431 : Nonempty (ℕ → Bool) := condition0
  have _h432 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic44 _ _ _ Shared03.fact37 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact220 : ¬(Countable (sp5)) :=
  have _h435 : Nonempty (ℕ → Bool) := condition0
  have _h436 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic44 _ _ _ Shared03.fact19 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact221 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h439 : Nonempty (ℕ → Bool) := condition0
  have _h440 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic36 _ _ _ fact64 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact222 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic37 _ _ _ Shared02.fact276 fact70 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h445 : Nonempty (ℕ → Bool) := condition0
  have _h446 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic36 _ _ _ fact74 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact224 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic37 _ _ _ Shared00.fact23 fact66 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact225 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact226 : ¬(FirstCountableTopology (sp5)) :=
  have _h453 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact80 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact227 : ¬(SequentialSpace (sp5)) :=
  have _h457 : Nonempty (ℕ → Bool) := condition0
  have _h458 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic42 _ _ _ fact86 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact228 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic9 _ _ fact227 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp5)))
private theorem fact229 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h462 : Nonempty (ℕ → Bool) := condition0
  have _h463 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic42 _ _ _ fact85 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact230 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h466 : Nonempty (ℕ → Bool) := condition0
  have _h467 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic42 _ _ _ fact82 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact231 : ¬(SeqCompactSpace (sp5)) :=
  have _h470 : Nonempty (ℕ → Bool) := condition0
  have _h471 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic42 _ _ _ fact58 («conditional_rule.product-sequentially-compact-reflection» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact232 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h474 : Nonempty (ℕ → Bool) := condition0
  have _h475 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic121 _ _ _ Shared03.fact41 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact233 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h478 : Nonempty (ℕ → Bool) := condition0
  have _h479 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic185 _ _ _ fact63 («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact234 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h482 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact73 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact235 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h485 : Nonempty (ℕ → Bool) := condition0
  have _h486 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic42 _ _ _ fact96 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact236 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h489 : Nonempty (ℕ → Bool) := condition0
  propLogic10 _ _ fact72 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact237 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h492 : Nonempty (ℕ → Bool) := condition0
  have _h493 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic42 _ _ _ fact99 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact238 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h496 : Nonempty (ℕ → Bool) := condition0
  have _h497 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic44 _ _ _ Shared03.fact57 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h500 : Nonempty (ℕ → Bool) := condition0
  have _h501 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic36 _ _ _ fact106 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact240 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h504 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic10 _ _ Shared00.fact34 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact241 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h507 : Nonempty (ℕ → Bool) := condition0
  have _h508 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic167 _ _ _ Shared00.fact35 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact242 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h511 : Nonempty (ℕ → Bool) := condition0
  have _h512 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic43 _ _ _ _ _ fact57 fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact243 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic37 _ _ _ Shared00.fact30 fact91 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact244 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h517 : Nonempty (ℕ → Bool) := condition0
  have _h518 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic36 _ _ _ fact124 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact245 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h521 : Nonempty (ℕ → Bool) := condition0
  have _h522 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic36 _ _ _ fact126 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact246 : ¬(PreconnectedSpace (sp5)) :=
  have _h525 : Nonempty (ℕ → Bool) := condition0
  have _h526 : Nonempty TopologyByExample.ContinuumCube := condition128
  propLogic44 _ _ _ Shared00.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact247 : CompactSpace (sp5) :=
  propLogic37 _ _ _ Shared03.fact5 fact57 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact248 : T2Space (sp5) :=
  propLogic37 _ _ _ Shared03.fact32 fact67 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact249 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h535 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h534 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic2 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) fact166 h535
    exact h534
private theorem fact251 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic12 _ _ _ fact185 fact145 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h542 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h541 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact133 h542
    exact h541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h543 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h540 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact252 h543
    exact h540
private theorem fact254 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact255 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic10 _ _ fact254 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact256 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic65 _ _ _ _ fact253 fact135 fact140 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact257 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic20 _ _ _ _ _ fact139 fact141 fact145 fact255 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact258 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ _ fact139 fact249 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem fact259 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic186 _ _ _ _ _ fact139 fact141 fact173 fact215 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact260 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact261 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic19 _ _ _ fact216 fact188 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact262 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact263 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact262 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition264 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := by
  have h564 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  exact h564
private theorem fact265 : ¬(Finite (sp0)) :=
  have _h563 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h565 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact263 («conditional_rule.product-finite» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact266 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact267 : ¬(Countable (sp0)) :=
  have _h570 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h571 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact266 («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact268 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic24 _ _ _ fact5 Shared02.fact295 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) (h1 := h1) (h2 := h2))
private theorem fact269 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic24 _ _ _ fact8 Shared02.fact316 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact270 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h578 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h579 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact12 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact271 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h582 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic10 _ _ fact14 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact272 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h585 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic10 _ _ fact16 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact273 : ¬(FirstCountableTopology (sp0)) :=
  have _h588 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic10 _ _ Shared02.fact307 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact274 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h592 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h593 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic99 _ _ _ Shared02.fact309 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact275 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic9 _ _ fact274 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact276 : SequentialSpace (sp0) :=
  propLogic101 _ _ _ _ _ _ _ _ _ fact26 fact33 fact7 Shared02.fact310 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact277 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic103 _ _ _ _ _ _ _ fact26 fact33 fact23 Shared02.fact304 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact278 : SeqCompactSpace (sp0) :=
  propLogic24 _ _ _ fact28 Shared02.fact313 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact279 : ¬(AlexandrovDiscrete TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact41 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact280 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic176 _ _ _ fact21 fact279 (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact281 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h607 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h608 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic107 _ _ _ fact280 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact282 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic41 _ _ fact277 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (sp0)))
private theorem fact283 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h613 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic10 _ _ fact11 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact284 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h616 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h617 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic108 _ _ _ fact34 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact285 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h620 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic10 _ _ fact10 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact286 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h623 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h624 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic108 _ _ _ fact37 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact287 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic35 _ _ _ _ fact287 fact33 fact42 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact289 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h631 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h632 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact288 («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h635 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h636 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact42 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact291 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
private theorem fact292 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact293 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact294 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ fact16 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact295 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic18 _ _ _ fact293 fact294 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact296 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h647 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic10 _ _ fact295 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact297 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact298 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic20 _ _ _ _ _ fact26 fact33 fact263 fact297 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4))
private theorem fact299 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h654 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h655 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic108 _ _ _ fact298 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact300 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h658 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h659 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic109 _ _ _ _ _ fact26 fact46 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact301 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h662 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h663 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact48 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact302 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h666 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h667 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact51 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact303 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h670 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h671 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition264
  propLogic100 _ _ _ fact50 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact304 : PreconnectedSpace (sp0) :=
  propLogic24 _ _ _ fact293 Shared02.fact300 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact305 : CompactSpace (sp0) :=
  propLogic24 _ _ _ fact26 Shared02.fact298 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact306 : T2Space (sp0) :=
  propLogic24 _ _ _ fact33 Shared02.fact314 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact307 : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact308 : ¬(Finite (sp1)) :=
  have _h682 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h683 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact60 («conditional_rule.product-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact309 : ¬(Countable (sp1)) :=
  have _h686 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h687 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact59 («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact310 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h690 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h691 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact64 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact311 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic24 _ _ _ fact70 Shared02.fact132 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact312 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h696 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h697 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact74 («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact313 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic24 _ _ _ fact66 Shared02.fact99 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact314 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact313 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp1)))
private theorem fact315 : ¬(FirstCountableTopology (sp1)) :=
  have _h704 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic10 _ _ fact80 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact316 : ¬(SequentialSpace (sp1)) :=
  have _h708 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h709 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact86 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact317 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic9 _ _ fact316 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (sp1)))
private theorem fact318 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h713 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h714 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact85 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact319 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h717 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h718 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact82 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact320 : ¬(SeqCompactSpace (sp1)) :=
  have _h721 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h722 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact58 («conditional_rule.product-sequentially-compact-reflection» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact321 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h725 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h726 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic107 _ _ _ fact92 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact322 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h729 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h730 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic148 _ _ _ fact63 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact323 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h733 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic10 _ _ fact73 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact324 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h736 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h737 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact96 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact325 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h740 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic10 _ _ fact72 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact326 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h743 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h744 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact99 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact327 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h747 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h748 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact101 («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h751 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h752 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact106 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact329 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h755 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic10 _ _ fact115 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact330 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h758 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h759 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic108 _ _ _ fact119 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact331 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h762 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h763 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic109 _ _ _ _ _ fact57 fact121 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact332 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h766 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h767 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic98 _ _ _ Shared02.fact112 («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact333 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h770 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h771 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact124 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact334 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h774 : Nonempty TopologyByExample.ContinuumCube := condition128
  have _h775 : Nonempty TopologyByExample.Helly.Space := condition129
  propLogic100 _ _ _ fact126 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact335 : PreconnectedSpace (sp1) :=
  propLogic24 _ _ _ fact110 Shared02.fact97 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact336 : CompactSpace (sp1) :=
  propLogic24 _ _ _ fact57 Shared02.fact94 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact337 : T2Space (sp1) :=
  propLogic24 _ _ _ fact67 Shared02.fact114 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact338 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem fact339 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem fact340 : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact341 : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic16 _ _ _ _ fact338 fact339 fact340 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact342 : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic8 _ _ fact341 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact343 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact344 : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogic46 _ _ _ _ fact338 fact339 fact343 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact345 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic27 _ _ _ fact343 fact344 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact346 : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem fact347 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic8 _ _ fact346 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact348 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic21 _ _ _ fact338 fact347 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact349 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic8 _ _ fact346 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact350 : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact351 : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact352 : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact353 : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact354 : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact355 : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic27 _ _ _ fact351 fact354 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact356 : T1Space TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact357 : ¬(DiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic9 _ _ fact340 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact358 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic13 _ _ _ fact350 fact357 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact359 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic22 _ _ _ fact356 fact358 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact360 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem fact361 : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic24 _ _ _ fact360 fact339 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact362 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic5 _ _ fact361 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact363 : SigmaCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact364 : LindelofSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact365 : ¬(HereditarilyLindelofSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic8 _ _ fact346 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact366 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic26 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact367 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic9 _ _ fact349 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact368 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic87 _ _ _ _ _ fact338 fact339 fact343 fact341 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact369 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem fact370 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic8 _ _ fact346 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact371 : ¬(IndiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic8 _ _ fact370 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact372 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic21 _ _ _ fact369 fact371 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact373 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic18 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact374 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic20 _ _ _ _ _ fact338 fact339 fact342 fact362 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h4 := h4))
private theorem fact375 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact376 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
-- 0011000111111100000000000000: product(cantor-set, cone-lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) := ⟨fact2, fact3, fact6, fact9, fact13, fact15, fact17, fact18, fact19, fact22, fact24, fact25, fact29, fact30, fact31, fact32, fact35, fact36, fact38, fact39, fact43, fact44, fact45, fact47, fact49, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false fact2) (dec_false fact3) (dec_true fact6) (dec_true fact9) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_true fact22) (dec_true fact24) (dec_true fact25) (dec_true fact29) (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), inferInstance, ⟨fact55, fact56⟩, realises13⟩
-- 0001011000000110000000000000: sum(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact61, fact62, fact65, fact71, fact75, fact76, fact78, fact81, fact84, fact87, fact88, fact89, fact90, fact93, fact94, fact95, fact97, fact98, fact100, fact102, fact107, fact116, fact120, fact122, fact123, fact125, fact127, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_true fact71) (dec_false fact75) (dec_true fact76) (dec_true fact78) (dec_false fact81) (dec_false fact84) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact100) (dec_false fact102) (dec_false fact107) (dec_false fact116) (dec_false fact120) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact131, fact132⟩, realises21⟩
-- 0011011111111101111010000000: product(double-arrow, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), @OrderTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) := ⟨fact147, fact150, fact154, fact157, fact161, fact164, fact165, fact170, fact171, fact176, fact180, fact181, fact186, fact192, fact193, fact198, fact201, fact202, fact203, fact204, fact160, fact207, fact210, fact146, fact211, fact212, fact213, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  Core.mk_realises 1556460 (dec_false fact147) (dec_false fact150) (dec_true fact154) (dec_true fact157) (dec_false fact161) (dec_true fact164) (dec_true fact165) (dec_true fact170) (dec_true fact171) (dec_true fact176) (dec_true fact180) (dec_true fact181) (dec_true fact186) (dec_true fact192) (dec_false fact193) (dec_true fact198) (dec_true fact201) (dec_true fact202) (dec_true fact203) (dec_false fact204) (dec_true fact160) (dec_false fact207) (dec_false fact210) (dec_false fact146) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), inferInstance, ⟨fact148, fact149⟩, realises59⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact228, fact227, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact228) (dec_false fact227) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact247, fact248⟩, realises94⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact145, fact143, fact153, fact156, fact249, fact163, fact168, fact169, fact174, fact175, fact179, fact250, fact185, fact251, fact255, fact195, fact173, fact256, fact178, fact215, fact159, fact206, fact257, fact166, fact258, fact259, fact260, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact145) (dec_true fact143) (dec_true fact153) (dec_true fact156) (dec_true fact249) (dec_true fact163) (dec_true fact168) (dec_true fact169) (dec_true fact174) (dec_true fact175) (dec_true fact179) (dec_true fact250) (dec_true fact185) (dec_true fact251) (dec_false fact255) (dec_true fact195) (dec_true fact173) (dec_true fact256) (dec_true fact178) (dec_true fact215) (dec_true fact159) (dec_false fact206) (dec_false fact257) (dec_true fact166) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact139, fact141⟩, realises128⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact275, fact276, fact277, fact274, fact278, fact281, fact282, fact283, fact284, fact285, fact286, fact289, fact290, fact296, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact265) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_false fact274) (dec_true fact278) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact289) (dec_false fact290) (dec_false fact296) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact305, fact306⟩, realises135⟩
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact263, fact266, fact5, fact8, fact12, fact14, fact16, fact7, fact20, fact21, fact23, fact307, fact28, fact280, fact297, fact11, fact34, fact10, fact37, fact288, fact42, fact295, fact298, fact46, fact48, fact51, fact50, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact263) (dec_false fact266) (dec_true fact5) (dec_true fact8) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true fact7) (dec_true fact20) (dec_true fact21) (dec_true fact23) (dec_true fact307) (dec_true fact28) (dec_true fact280) (dec_false fact297) (dec_false fact11) (dec_false fact34) (dec_false fact10) (dec_false fact37) (dec_false fact288) (dec_false fact42) (dec_false fact295) (dec_false fact298) (dec_false fact46) (dec_false fact48) (dec_false fact51) (dec_false fact50) (dec_true fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact26, fact33⟩, realises143⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact317, fact316, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_true fact313) (dec_true fact314) (dec_false fact315) (dec_false fact317) (dec_false fact316) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact336, fact337⟩, realises151⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨Shared01.fact102, Shared01.fact91, Shared01.fact79, Shared01.fact89, Shared01.fact113, Shared01.fact110, Shared01.fact93, Shared01.fact92, Shared01.fact104, Shared01.fact103, Shared01.fact94, Shared01.fact109, Shared01.fact116, Shared01.fact98, Shared01.fact88, Shared01.fact114, Shared01.fact108, Shared01.fact83, Shared01.fact111, Shared01.fact115, Shared01.fact117, Shared01.fact100, Shared01.fact101, Shared01.fact82, Shared01.fact96, Shared01.fact97, Shared01.fact90, Shared01.fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false Shared01.fact102) (dec_false Shared01.fact91) (dec_false Shared01.fact79) (dec_true Shared01.fact89) (dec_false Shared01.fact113) (dec_false Shared01.fact110) (dec_false Shared01.fact93) (dec_false Shared01.fact92) (dec_false Shared01.fact104) (dec_false Shared01.fact103) (dec_false Shared01.fact94) (dec_true Shared01.fact109) (dec_true Shared01.fact116) (dec_true Shared01.fact98) (dec_false Shared01.fact88) (dec_false Shared01.fact114) (dec_false Shared01.fact108) (dec_true Shared01.fact83) (dec_false Shared01.fact111) (dec_false Shared01.fact115) (dec_false Shared01.fact117) (dec_false Shared01.fact100) (dec_false Shared01.fact101) (dec_true Shared01.fact82) (dec_false Shared01.fact96) (dec_false Shared01.fact97) (dec_false Shared01.fact90) (dec_true Shared01.fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨Shared01.fact81, Shared01.fact84⟩, realises162⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨fact60, fact59, fact64, fact70, fact74, fact66, fact77, fact80, fact83, fact86, fact85, fact82, fact58, fact92, fact63, fact73, fact96, fact72, fact99, fact101, fact106, fact115, fact119, fact121, fact91, fact124, fact126, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false fact60) (dec_false fact59) (dec_false fact64) (dec_true fact70) (dec_false fact74) (dec_true fact66) (dec_true fact77) (dec_false fact80) (dec_false fact83) (dec_false fact86) (dec_false fact85) (dec_false fact82) (dec_false fact58) (dec_true fact92) (dec_true fact63) (dec_false fact73) (dec_false fact96) (dec_false fact72) (dec_false fact99) (dec_false fact101) (dec_false fact106) (dec_false fact115) (dec_false fact119) (dec_false fact121) (dec_true fact91) (dec_false fact124) (dec_false fact126) (dec_true fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨fact57, fact67⟩, realises166⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact342, fact341, fact344, fact345, fact348, fact349, fact346, fact343, fact350, fact351, fact352, fact353, fact355, fact359, fact362, fact366, fact360, fact361, fact367, fact368, fact372, fact373, fact374, fact340, fact347, fact375, fact376, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact342) (dec_false fact341) (dec_true fact344) (dec_true fact345) (dec_false fact348) (dec_false fact349) (dec_false fact346) (dec_true fact343) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_true fact355) (dec_true fact359) (dec_false fact362) (dec_false fact366) (dec_true fact360) (dec_true fact361) (dec_false fact367) (dec_false fact368) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact340) (dec_false fact347) (dec_true fact375) (dec_true fact376) (dec_true fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨fact338, fact339⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
