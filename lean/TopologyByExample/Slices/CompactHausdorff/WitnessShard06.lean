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
import TopologyByExample.Theorems.CountableSpread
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
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomogeneousMoreArrow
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
  propLogic51 _ _ _ Shared03.fact39 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3 : ¬(Countable (sp3)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition0
  have _h9 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic51 _ _ _ Shared03.fact19 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem fact5 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic6 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic43 _ _ _ Shared03.fact1 fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem fact7 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem fact8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic30 _ _ _ fact7 fact5 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic43 _ _ _ Shared02.fact57 fact8 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact10 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem fact11 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact12 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact13 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h24 : Nonempty (ℕ → Bool) := condition0
  have _h25 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic93 _ _ _ fact12 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact14 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem fact15 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h28 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact14 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact16 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact17 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h31 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact16 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact18 : FirstCountableTopology (sp3) :=
  propLogic43 _ _ _ Shared03.fact25 fact7 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact19 : FrechetUrysohnSpace (sp3) :=
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact20 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact21 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact22 : SequentialSpace (sp3) :=
  propLogic52 _ _ _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact34 Shared03.fact25 fact21 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact23 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact24 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic48 _ _ _ _ _ _ _ Shared03.fact5 Shared03.fact34 Shared03.fact275 fact23 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25 : TopologyByExample.RadialSpace (sp3) :=
  propLogic5 _ _ fact19 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact26 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem fact27 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact28 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic30 _ _ _ fact21 fact27 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact29 : SeqCompactSpace (sp3) :=
  propLogic43 _ _ _ Shared03.fact38 fact28 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact30 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h56 : Nonempty (ℕ → Bool) := condition0
  have _h57 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic117 _ _ _ Shared03.fact43 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact31 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact32 : T2Space (sp3) :=
  propLogic43 _ _ _ Shared03.fact34 fact31 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact33 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic23 _ _ _ fact32 fact29 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact34 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h64 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact11 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact35 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ _ fact31 fact10 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact36 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h69 : Nonempty (ℕ → Bool) := condition0
  have _h70 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic49 _ _ _ fact35 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact37 : ¬(CompletelyNormalSpace (sp3)) :=
  have _h73 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact10 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact38 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact39 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h78 : Nonempty (ℕ → Bool) := condition0
  have _h79 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic49 _ _ _ fact38 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact40 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h82 : Nonempty (ℕ → Bool) := condition0
  have _h83 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic51 _ _ _ Shared03.fact60 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact41 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem fact42 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact43 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic10 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h88 : Nonempty (ℕ → Bool) := condition0
  have _h89 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic93 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact45 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h92 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ Shared02.fact34 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact46 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h95 : Nonempty (ℕ → Bool) := condition0
  have _h96 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic159 _ _ _ Shared02.fact35 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h100 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h99 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact10 h100
  exact h99
private theorem fact48 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h101 : Nonempty (ℕ → Bool) := condition0
  have _h102 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic50 _ _ _ _ _ fact26 fact47 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact49 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact50 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h107 : Nonempty (ℕ → Bool) := condition0
  have _h108 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic93 _ _ _ fact49 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact51 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact53 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h113 : Nonempty (ℕ → Bool) := condition0
  have _h114 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic93 _ _ _ fact52 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact54 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h117 : Nonempty (ℕ → Bool) := condition0
  have _h118 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic93 _ _ _ fact51 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact55 : ¬(PreconnectedSpace (sp3)) :=
  have _h121 : Nonempty (ℕ → Bool) := condition0
  have _h122 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic51 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact56 : CompactSpace (sp3) :=
  propLogic43 _ _ _ Shared03.fact5 fact26 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact57 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
private theorem fact58 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
private theorem fact59 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact60 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact61 : ¬(Finite (sp2)) :=
  propLogic96 _ _ _ fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact62 : ¬(Countable (sp2)) :=
  propLogic96 _ _ _ fact59 («conditional_rule.sum-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact63 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
private theorem fact64 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact65 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic96 _ _ _ fact64 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact66 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
private theorem fact67 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
private theorem fact68 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact69 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic27 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact70 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic30 _ _ _ fact66 fact69 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact71 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic98 _ _ _ fact70 Shared00.fact162 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact72 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
private theorem fact73 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact74 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic96 _ _ _ fact74 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic98 _ _ _ fact66 Shared00.fact125 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact77 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
private theorem fact78 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic98 _ _ _ fact77 Shared00.fact131 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact79 : T1Space TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
private theorem fact80 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ _ fact57 fact79 fact64 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact81 : ¬(FirstCountableTopology (sp2)) :=
  propLogic96 _ _ _ fact80 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact82 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ _ fact57 fact67 fact58 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact83 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)))
private theorem fact84 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic96 _ _ _ fact83 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact85 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact86 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact85 fact58 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact87 : ¬(SequentialSpace (sp2)) :=
  propLogic96 _ _ _ fact86 («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact88 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic96 _ _ _ fact88 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact90 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic96 _ _ _ fact82 («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : ¬(SeqCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact58 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
private theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic78 _ _ _ fact92 fact60 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact94 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic103 _ _ _ fact93 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic103 _ _ _ fact63 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic96 _ _ _ fact73 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact97 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ _ fact67 fact72 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact98 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic96 _ _ _ fact97 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic96 _ _ _ fact72 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact100 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
private theorem fact101 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
private theorem fact102 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic96 _ _ _ fact101 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact104 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic96 _ _ _ fact103 («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact105 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
private theorem fact106 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact107 : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact108 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact106 fact107 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
private theorem fact109 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic96 _ _ _ fact108 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact110 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic47 _ _ _ fact57 fact67 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact111 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact112 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact113 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact114 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact106 fact113 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact115 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic96 _ _ _ fact114 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact116 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic47 _ _ _ fact57 fact67 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact117 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact118 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic24 _ _ _ _ fact117 fact67 fact93 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)))
private theorem fact119 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic96 _ _ _ fact118 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h236 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h235 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) fact72 h236
  exact h235
private theorem fact121 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic114 _ _ _ _ _ fact57 Shared00.fact120 fact120 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact122 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic94 _ _ _ Shared00.fact138 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact123 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact77 fact74 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact124 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact123 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact125 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic20 _ _ _ fact66 fact74 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact126 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic96 _ _ _ fact125 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition127 : Nonempty TopologyByExample.ContinuumCube := by
  have h249 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition128 : Nonempty TopologyByExample.Helly.Space := by
  have h251 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h251
private theorem fact129 : ¬(PreconnectedSpace (sp2)) :=
  have _h250 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h252 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact130 : CompactSpace (sp2) :=
  propLogic98 _ _ _ fact57 Shared00.fact120 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact131 : T2Space (sp2) :=
  propLogic98 _ _ _ fact67 Shared00.fact140 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact132 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact133 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem fact134 : T2Space ℕ :=
  propLogic5 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem fact135 : T1Space ℕ :=
  propLogic6 _ _ fact134 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
private theorem fact136 : T1Space (OnePoint (ℕ)) :=
  propLogic38 _ _ fact135 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact137 : T1Space (sp4) :=
  propLogic43 _ _ _ Shared03.fact339 fact136 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact138 : CompactSpace (OnePoint (ℕ)) :=
  propLogic31 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact139 : WeaklyLocallyCompactSpace ℕ :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact140 : T2Space (OnePoint (ℕ)) :=
  propLogic37 _ _ _ fact134 fact139 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact141 : Countable ℕ :=
  have h279 : Countable ℕ := inferInstance
  let : Countable ℕ := h279
  (by
    let X := ℕ
    let h_countable := h279
    exact (inferInstance))
private theorem fact142 : Countable (OnePoint (ℕ)) :=
  propLogic38 _ _ fact141 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact143 : ¬(Finite ℕ) :=
  have h283 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h283
  (by
    let X := ℕ
    let h_infinite := h283
    exact (Infinite.not_finite))
private theorem fact144 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic34 _ _ fact143 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact145 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic171 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact328 Shared03.fact337 Shared03.fact334 Shared03.fact350 fact138 fact140 fact142 fact144 («conditional_rule.product-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact146 : ¬(Finite (sp4)) :=
  propLogic20 _ _ _ fact137 fact145 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (sp4)))
private theorem fact147 : CompactSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact328 fact138 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact148 : T2Space (sp4) :=
  propLogic43 _ _ _ Shared03.fact337 fact140 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact149 : ¬(Countable (sp4)) :=
  propLogic16 _ _ _ _ fact147 fact148 fact145 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp4)))
private theorem fact150 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact151 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic6 _ _ fact150 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem fact152 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic38 _ _ fact151 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem fact153 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic43 _ _ _ Shared03.fact346 fact152 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))) (h1 := h1) (h2 := h2))
private theorem fact154 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem fact155 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic40 _ _ _ _ fact139 fact134 fact154 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem fact156 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic43 _ _ _ Shared02.fact101 fact155 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact157 : ZeroDimensionalSpace ℕ :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem fact158 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ _ fact157 fact139 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact159 : ZeroDimensionalSpace (sp4) :=
  propLogic43 _ _ _ Shared02.fact102 fact158 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact160 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic172 _ _ _ _ _ fact147 fact148 fact159 fact145 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (sp4)))
private theorem fact161 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact162 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic38 _ _ fact161 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact163 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact334 fact162 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact164 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h326 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h325 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic173 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact141 fact132 h326
    exact h325
private theorem fact166 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact167 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic38 _ _ fact166 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h331 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h324 : FirstCountableTopology (OnePoint (ℕ)) := propLogic107 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact165 fact167 h331
    exact h324
private theorem fact169 : FirstCountableTopology (sp4) :=
  propLogic43 _ _ _ Shared03.fact332 fact168 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact170 : FrechetUrysohnSpace (sp4) :=
  propLogic5 _ _ fact169 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)))
private theorem fact171 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem fact172 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic174 _ _ _ _ fact134 fact139 fact171 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact173 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic166 _ _ _ _ fact138 fact140 fact172 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem fact174 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact173 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem fact175 : SequentialSpace (sp4) :=
  propLogic52 _ _ _ _ _ _ _ _ _ Shared03.fact328 Shared03.fact337 Shared03.fact332 fact174 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact176 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic5 _ _ fact141 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem fact177 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic38 _ _ fact176 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem fact178 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
private theorem fact179 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic48 _ _ _ _ _ _ _ Shared03.fact328 Shared03.fact337 Shared02.fact78 fact178 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact180 : TopologyByExample.RadialSpace (sp4) :=
  propLogic5 _ _ fact170 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact181 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact182 : SecondCountableTopology ℕ :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact183 : FirstCountableTopology ℕ :=
  propLogic6 _ _ fact182 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
private theorem fact184 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ fact183 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem fact185 : SeqCompactSpace (sp4) :=
  propLogic43 _ _ _ Shared03.fact364 fact184 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact186 : ¬(CompactSpace ℕ) :=
  propLogic85 _ _ _ fact132 fact143 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem fact187 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic59 _ _ fact186 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition188 : Nonempty TopologyByExample.DoubleArrow := by
  have h370 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h370
private theorem fact189 : ¬(DiscreteTopology (sp4)) :=
  have _h371 : Nonempty TopologyByExample.DoubleArrow := condition188
  propLogic36 _ _ fact187 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact190 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic26 _ _ _ fact175 fact189 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (sp4)))
private theorem fact191 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic28 _ _ _ fact137 fact190 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (sp4)) (h2 := h2))
private theorem fact192 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic23 _ _ _ fact148 fact185 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact193 : NormalSpace (OnePoint (ℕ)) :=
  propLogic33 _ _ _ _ fact134 fact139 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact194 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic86 _ _ _ _ fact142 fact136 fact193 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem fact195 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic175 _ _ _ _ _ _ _ _ fact132 fact141 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact196 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic5 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact197 : PerfectlyNormalSpace (sp4) :=
  propLogic176 _ _ _ _ _ _ _ _ Shared03.fact328 Shared03.fact337 Shared03.fact340 fact138 fact140 fact194 fact196 («conditional_rule.product-compact-perfectly-normal-second-countable-second» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact198 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
private theorem fact199 : ParacompactSpace (sp4) :=
  propLogic177 _ _ _ Shared03.fact328 fact198 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact200 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic27 _ _ _ fact199 fact197 (fun _ _ ↦ «conditional_rule.paracompact-perfectly-normal-implies-hereditarily-paracompact» (X := (sp4)))
private theorem fact201 : CompletelyNormalSpace (sp4) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact202 : TopologyByExample.HereditarilySeparableSpace (sp4) :=
  propLogic178 _ _ _ _ _ Shared02.fact77 fact196 («conditional_rule.product-hereditarily-separable-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact203 : TopologyByExample.HomogeneousSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.homogeneous
private theorem fact204 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DoubleArrow) :=
  propLogic71 _ _ _ fact203 Shared02.fact80 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint (sp4)) :=
  propLogic51 _ _ _ fact204 («conditional_rule.product-has-isolated-point» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact206 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DoubleArrow) :=
  have _h404 : Nonempty TopologyByExample.DoubleArrow := condition188
  propLogic0 _ _ Shared02.fact100 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact207 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic179 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact208 : ¬(TopologyByExample.NowhereLocallyCompactSpace (sp4)) :=
  propLogic118 _ _ _ fact206 fact207 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact209 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic180 _ _ _ fact205 fact208 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (sp4)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h417 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h416 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic5 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact132 h417
    exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h418 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h415 : CompletelyNormalSpace ℕ := propLogic6 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact210 h418
    exact h415
private theorem fact212 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic14 _ _ fact211 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact213 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic36 _ _ fact212 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic21 _ _ _ _ _ fact138 fact140 fact144 fact213 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact215 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic3 _ _ fact214 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact216 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h423 : Nonempty TopologyByExample.DoubleArrow := condition188
  propLogic36 _ _ fact215 («conditional_rule.product-extremally-disconnected-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact217 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic33 _ _ _ _ fact134 fact139 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact218 : CompletelyRegularSpace (sp4) :=
  propLogic43 _ _ _ Shared02.fact69 fact217 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact219 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic142 _ _ _ _ fact218 fact164 fact216 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp4)) (h3 := h3))
private theorem fact220 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic12 _ _ _ fact201 fact160 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (sp4)))
private theorem fact221 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic12 _ _ _ fact164 fact160 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp4)) (h2 := h2))
private theorem fact222 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic20 _ _ _ fact163 fact160 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp4)))
private theorem fact223 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic5 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact224 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic38 _ _ fact223 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact225 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic18 _ _ _ fact224 fact136 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact226 : TotallyDisconnectedSpace (sp4) :=
  propLogic43 _ _ _ Shared02.fact99 fact225 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact227 : ¬(PreconnectedSpace (sp4)) :=
  propLogic20 _ _ _ fact226 fact189 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact228 : ¬(Finite (sp5)) :=
  have _h448 : Nonempty (ℕ → Bool) := condition0
  have _h449 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic51 _ _ _ Shared03.fact39 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact229 : ¬(Countable (sp5)) :=
  have _h452 : Nonempty (ℕ → Bool) := condition0
  have _h453 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic51 _ _ _ Shared03.fact19 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact230 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h456 : Nonempty (ℕ → Bool) := condition0
  have _h457 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic93 _ _ _ fact64 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact231 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic43 _ _ _ Shared02.fact57 fact70 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact232 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h462 : Nonempty (ℕ → Bool) := condition0
  have _h463 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic93 _ _ _ fact74 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact233 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic43 _ _ _ Shared02.fact23 fact66 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact234 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact235 : ¬(FirstCountableTopology (sp5)) :=
  have _h470 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact80 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact236 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h474 : Nonempty (ℕ → Bool) := condition0
  have _h475 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic49 _ _ _ fact82 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact237 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic3 _ _ fact236 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact238 : ¬(SequentialSpace (sp5)) :=
  have _h479 : Nonempty (ℕ → Bool) := condition0
  have _h480 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic49 _ _ _ fact86 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact239 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h483 : Nonempty (ℕ → Bool) := condition0
  have _h484 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic49 _ _ _ fact88 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact240 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h488 : Nonempty (ℕ → Bool) := condition0
  have _h489 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic181 _ _ _ fact63 («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact241 : T2Space (sp5) :=
  propLogic43 _ _ _ Shared03.fact34 fact67 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact242 : ¬(SeqCompactSpace (sp5)) :=
  propLogic8 _ _ _ fact240 fact241 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact243 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h495 : Nonempty (ℕ → Bool) := condition0
  have _h496 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic117 _ _ _ Shared03.fact43 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact244 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h499 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact73 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact245 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h502 : Nonempty (ℕ → Bool) := condition0
  have _h503 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic49 _ _ _ fact97 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact246 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h506 : Nonempty (ℕ → Bool) := condition0
  propLogic36 _ _ fact72 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact247 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h509 : Nonempty (ℕ → Bool) := condition0
  have _h510 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic49 _ _ _ fact101 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact248 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h513 : Nonempty (ℕ → Bool) := condition0
  have _h514 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic51 _ _ _ Shared03.fact60 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h517 : Nonempty (ℕ → Bool) := condition0
  have _h518 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic93 _ _ _ fact108 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact250 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h521 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic36 _ _ Shared02.fact34 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact251 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h524 : Nonempty (ℕ → Bool) := condition0
  have _h525 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic159 _ _ _ Shared02.fact35 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact252 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h528 : Nonempty (ℕ → Bool) := condition0
  have _h529 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic50 _ _ _ _ _ fact57 fact120 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact253 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic43 _ _ _ Shared02.fact30 fact92 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact254 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h534 : Nonempty (ℕ → Bool) := condition0
  have _h535 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic93 _ _ _ fact123 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact255 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h538 : Nonempty (ℕ → Bool) := condition0
  have _h539 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic93 _ _ _ fact125 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact256 : ¬(PreconnectedSpace (sp5)) :=
  have _h542 : Nonempty (ℕ → Bool) := condition0
  have _h543 : Nonempty TopologyByExample.ContinuumCube := condition127
  propLogic51 _ _ _ Shared02.fact13 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact257 : CompactSpace (sp5) :=
  propLogic43 _ _ _ Shared03.fact5 fact57 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact258 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h550 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h549 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic5 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) fact165 h550
    exact h549
private theorem fact260 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic22 _ _ _ fact184 fact144 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact261 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic32 _ _ _ _ fact211 fact134 fact139 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact262 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic47 _ _ _ fact138 fact258 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem fact263 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic182 _ _ _ _ _ fact138 fact140 fact172 fact224 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact264 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact263 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact265 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic20 _ _ _ fact225 fact187 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact266 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact267 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact266 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition268 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := by
  have h569 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  exact h569
private theorem fact269 : ¬(Finite (sp0)) :=
  have _h568 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h570 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact267 («conditional_rule.product-finite» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact270 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact271 : ¬(Countable (sp0)) :=
  have _h575 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h576 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact270 («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact272 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic27 _ _ _ fact5 Shared00.fact329 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) (h1 := h1) (h2 := h2))
private theorem fact273 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic27 _ _ _ fact8 Shared00.fact350 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact274 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h583 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h584 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact12 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact275 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h587 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic36 _ _ fact14 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact276 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h590 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic36 _ _ fact16 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact277 : ¬(FirstCountableTopology (sp0)) :=
  have _h593 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic36 _ _ Shared00.fact341 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact278 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h597 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h598 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic95 _ _ _ Shared00.fact343 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact279 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact280 : SequentialSpace (sp0) :=
  propLogic97 _ _ _ _ _ _ _ _ _ fact26 fact31 fact7 Shared00.fact344 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact281 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic99 _ _ _ _ _ _ _ fact26 fact31 fact23 Shared00.fact338 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact282 : SeqCompactSpace (sp0) :=
  propLogic27 _ _ _ fact28 Shared00.fact347 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact283 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact284 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact285 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic26 _ _ _ fact21 fact284 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact286 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic28 _ _ _ fact283 fact285 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact287 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h616 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h617 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic103 _ _ _ fact286 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact288 : T2Space (sp0) :=
  propLogic27 _ _ _ fact31 Shared00.fact348 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact289 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic23 _ _ _ fact288 fact282 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact290 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h624 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic36 _ _ fact11 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact291 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h627 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h628 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic104 _ _ _ fact35 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact292 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h631 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic36 _ _ fact10 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact293 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h634 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h635 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic104 _ _ _ fact38 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact294 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact295 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic64 _ _ _ _ fact294 fact31 fact43 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact296 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h642 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h643 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact295 («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h646 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h647 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact298 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
private theorem fact299 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact298 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact300 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact301 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact302 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ _ fact300 fact301 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact303 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h658 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic36 _ _ fact302 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact304 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic14 _ _ fact5 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact305 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic21 _ _ _ _ _ fact26 fact31 fact267 fact304 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4))
private theorem fact306 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h665 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h666 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic104 _ _ _ fact305 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact307 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h669 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h670 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic105 _ _ _ _ _ fact26 fact47 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact308 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h673 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h674 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact49 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact309 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h677 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h678 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact52 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact310 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h681 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h682 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition268
  propLogic96 _ _ _ fact51 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact311 : PreconnectedSpace (sp0) :=
  propLogic27 _ _ _ fact300 Shared00.fact334 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact312 : CompactSpace (sp0) :=
  propLogic27 _ _ _ fact26 Shared00.fact332 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact313 : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact314 : ¬(Finite (sp1)) :=
  have _h691 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h692 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact60 («conditional_rule.product-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact315 : ¬(Countable (sp1)) :=
  have _h695 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h696 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact59 («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact316 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h699 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h700 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact64 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact317 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic27 _ _ _ fact70 Shared00.fact162 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact318 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h705 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h706 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact74 («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact319 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic27 _ _ _ fact66 Shared00.fact125 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact320 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp1)))
private theorem fact321 : ¬(FirstCountableTopology (sp1)) :=
  have _h713 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic36 _ _ fact80 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact322 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h717 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h718 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic104 _ _ _ fact82 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact323 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact324 : ¬(SequentialSpace (sp1)) :=
  have _h722 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h723 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic104 _ _ _ fact86 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact325 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h726 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h727 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic104 _ _ _ fact88 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact326 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h731 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h732 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic143 _ _ _ fact63 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact327 : T2Space (sp1) :=
  propLogic27 _ _ _ fact67 Shared00.fact140 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact328 : ¬(SeqCompactSpace (sp1)) :=
  propLogic8 _ _ _ fact326 fact327 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact329 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h738 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h739 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic103 _ _ _ fact93 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact330 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h742 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic36 _ _ fact73 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact331 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h745 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h746 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic104 _ _ _ fact97 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact332 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h749 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic36 _ _ fact72 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact333 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h752 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h753 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic104 _ _ _ fact101 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact334 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h756 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h757 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact103 («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact335 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h760 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h761 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact108 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact336 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h764 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic36 _ _ fact114 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact337 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h767 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h768 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic104 _ _ _ fact118 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact338 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h771 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h772 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic105 _ _ _ _ _ fact57 fact120 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact339 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h775 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h776 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic94 _ _ _ Shared00.fact138 («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact340 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h779 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h780 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact123 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact341 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h783 : Nonempty TopologyByExample.ContinuumCube := condition127
  have _h784 : Nonempty TopologyByExample.Helly.Space := condition128
  propLogic96 _ _ _ fact125 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact342 : PreconnectedSpace (sp1) :=
  propLogic27 _ _ _ fact106 Shared00.fact123 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact343 : CompactSpace (sp1) :=
  propLogic27 _ _ _ fact57 Shared00.fact120 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact344 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem fact345 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem fact346 : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact347 : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic16 _ _ _ _ fact344 fact345 fact346 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact348 : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact349 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact350 : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogic75 _ _ _ _ fact344 fact345 fact349 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact351 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic30 _ _ _ fact349 fact350 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact352 : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem fact353 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact354 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic10 _ _ _ fact344 fact353 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact355 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact356 : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact349 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact357 : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact358 : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact357 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact359 : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact360 : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact361 : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic30 _ _ _ fact357 fact360 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact362 : T1Space TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact345 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact363 : ¬(DiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact364 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic19 _ _ _ fact356 fact363 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact365 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic28 _ _ _ fact362 fact364 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact366 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem fact367 : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic27 _ _ _ fact366 fact345 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact368 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic14 _ _ fact367 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact369 : SigmaCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact344 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact370 : LindelofSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact369 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact371 : ¬(HereditarilyLindelofSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact372 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic26 _ _ _ fact370 fact371 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact373 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact374 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic29 _ _ _ _ _ fact344 fact345 fact349 fact347 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact375 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem fact376 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact377 : ¬(IndiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact376 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact378 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic10 _ _ _ fact375 fact377 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact379 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic12 _ _ _ fact375 fact376 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact380 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic21 _ _ _ _ _ fact344 fact345 fact348 fact368 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h4 := h4))
private theorem fact381 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact382 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
-- 0011000111111100000000000000: product(cantor-set, cone-lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness13 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) := ⟨fact2, fact3, fact6, fact9, fact13, fact15, fact17, fact18, fact19, fact22, fact24, fact25, fact29, fact30, fact33, fact34, fact36, fact37, fact39, fact40, fact44, fact45, fact46, fact48, fact50, fact53, fact54, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises13 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false fact2) (dec_false fact3) (dec_true fact6) (dec_true fact9) (dec_false fact13) (dec_false fact15) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_true fact22) (dec_true fact24) (dec_true fact25) (dec_true fact29) (dec_true fact30) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_false fact53) (dec_false fact54) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow13 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), inferInstance, ⟨fact56, fact32⟩, realises13⟩
-- 0001011000000110000000000000: sum(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact61, fact62, fact65, fact71, fact75, fact76, fact78, fact81, fact84, fact87, fact89, fact90, fact91, fact94, fact95, fact96, fact98, fact99, fact102, fact104, fact109, fact115, fact119, fact121, fact122, fact124, fact126, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_true fact71) (dec_false fact75) (dec_true fact76) (dec_true fact78) (dec_false fact81) (dec_false fact84) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact102) (dec_false fact104) (dec_false fact109) (dec_false fact115) (dec_false fact119) (dec_false fact121) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact130, fact131⟩, realises21⟩
-- 0011011111111101111010000000: product(double-arrow, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), @OrderTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) := ⟨fact146, fact149, fact153, fact156, fact160, fact163, fact164, fact169, fact170, fact175, fact179, fact180, fact185, fact191, fact192, fact197, fact200, fact201, fact202, fact209, fact159, fact216, fact219, fact145, fact220, fact221, fact222, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  Core.mk_realises 1556460 (dec_false fact146) (dec_false fact149) (dec_true fact153) (dec_true fact156) (dec_false fact160) (dec_true fact163) (dec_true fact164) (dec_true fact169) (dec_true fact170) (dec_true fact175) (dec_true fact179) (dec_true fact180) (dec_true fact185) (dec_true fact191) (dec_false fact192) (dec_true fact197) (dec_true fact200) (dec_true fact201) (dec_true fact202) (dec_false fact209) (dec_true fact159) (dec_false fact216) (dec_false fact219) (dec_false fact145) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), inferInstance, ⟨fact147, fact148⟩, realises59⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact237, fact238, fact239, fact236, fact242, fact243, fact240, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_true fact233) (dec_true fact234) (dec_false fact235) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact236) (dec_false fact242) (dec_true fact243) (dec_true fact240) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact257, fact241⟩, realises94⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact144, fact142, fact152, fact155, fact258, fact162, fact167, fact168, fact173, fact174, fact178, fact259, fact184, fact260, fact213, fact194, fact172, fact261, fact177, fact224, fact158, fact215, fact214, fact165, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact144) (dec_true fact142) (dec_true fact152) (dec_true fact155) (dec_true fact258) (dec_true fact162) (dec_true fact167) (dec_true fact168) (dec_true fact173) (dec_true fact174) (dec_true fact178) (dec_true fact259) (dec_true fact184) (dec_true fact260) (dec_false fact213) (dec_true fact194) (dec_true fact172) (dec_true fact261) (dec_true fact177) (dec_true fact224) (dec_true fact158) (dec_false fact215) (dec_false fact214) (dec_true fact165) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact138, fact140⟩, realises128⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact269, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact279, fact280, fact281, fact278, fact282, fact287, fact289, fact290, fact291, fact292, fact293, fact296, fact297, fact303, fact306, fact307, fact308, fact309, fact310, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact269) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_false fact278) (dec_true fact282) (dec_true fact287) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact296) (dec_false fact297) (dec_false fact303) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact312, fact288⟩, realises135⟩
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact267, fact270, fact5, fact8, fact12, fact14, fact16, fact7, fact20, fact21, fact23, fact313, fact28, fact286, fact304, fact11, fact35, fact10, fact38, fact295, fact43, fact302, fact305, fact47, fact49, fact52, fact51, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact267) (dec_false fact270) (dec_true fact5) (dec_true fact8) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true fact7) (dec_true fact20) (dec_true fact21) (dec_true fact23) (dec_true fact313) (dec_true fact28) (dec_true fact286) (dec_false fact304) (dec_false fact11) (dec_false fact35) (dec_false fact10) (dec_false fact38) (dec_false fact295) (dec_false fact43) (dec_false fact302) (dec_false fact305) (dec_false fact47) (dec_false fact49) (dec_false fact52) (dec_false fact51) (dec_true fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact26, fact31⟩, realises143⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact323, fact324, fact325, fact322, fact328, fact329, fact326, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact322) (dec_false fact328) (dec_true fact329) (dec_true fact326) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact343, fact327⟩, realises151⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨Shared01.fact171, Shared01.fact160, Shared01.fact148, Shared01.fact158, Shared01.fact182, Shared01.fact179, Shared01.fact162, Shared01.fact161, Shared01.fact173, Shared01.fact172, Shared01.fact163, Shared01.fact178, Shared01.fact185, Shared01.fact167, Shared01.fact157, Shared01.fact183, Shared01.fact177, Shared01.fact152, Shared01.fact180, Shared01.fact184, Shared01.fact186, Shared01.fact169, Shared01.fact170, Shared01.fact151, Shared01.fact165, Shared01.fact166, Shared01.fact159, Shared01.fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false Shared01.fact171) (dec_false Shared01.fact160) (dec_false Shared01.fact148) (dec_true Shared01.fact158) (dec_false Shared01.fact182) (dec_false Shared01.fact179) (dec_false Shared01.fact162) (dec_false Shared01.fact161) (dec_false Shared01.fact173) (dec_false Shared01.fact172) (dec_false Shared01.fact163) (dec_true Shared01.fact178) (dec_true Shared01.fact185) (dec_true Shared01.fact167) (dec_false Shared01.fact157) (dec_false Shared01.fact183) (dec_false Shared01.fact177) (dec_true Shared01.fact152) (dec_false Shared01.fact180) (dec_false Shared01.fact184) (dec_false Shared01.fact186) (dec_false Shared01.fact169) (dec_false Shared01.fact170) (dec_true Shared01.fact151) (dec_false Shared01.fact165) (dec_false Shared01.fact166) (dec_false Shared01.fact159) (dec_true Shared01.fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨Shared01.fact150, Shared01.fact153⟩, realises162⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨fact60, fact59, fact64, fact70, fact74, fact66, fact77, fact80, fact83, fact86, fact88, fact82, fact58, fact93, fact63, fact73, fact97, fact72, fact101, fact103, fact108, fact114, fact118, fact120, fact92, fact123, fact125, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false fact60) (dec_false fact59) (dec_false fact64) (dec_true fact70) (dec_false fact74) (dec_true fact66) (dec_true fact77) (dec_false fact80) (dec_false fact83) (dec_false fact86) (dec_false fact88) (dec_false fact82) (dec_false fact58) (dec_true fact93) (dec_true fact63) (dec_false fact73) (dec_false fact97) (dec_false fact72) (dec_false fact101) (dec_false fact103) (dec_false fact108) (dec_false fact114) (dec_false fact118) (dec_false fact120) (dec_true fact92) (dec_false fact123) (dec_false fact125) (dec_true fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨fact57, fact67⟩, realises166⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact348, fact347, fact350, fact351, fact354, fact355, fact352, fact349, fact356, fact357, fact358, fact359, fact361, fact365, fact368, fact372, fact366, fact367, fact373, fact374, fact378, fact379, fact380, fact346, fact353, fact381, fact382, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact348) (dec_false fact347) (dec_true fact350) (dec_true fact351) (dec_false fact354) (dec_false fact355) (dec_false fact352) (dec_true fact349) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_true fact359) (dec_true fact361) (dec_true fact365) (dec_false fact368) (dec_false fact372) (dec_true fact366) (dec_true fact367) (dec_false fact373) (dec_false fact374) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact346) (dec_false fact353) (dec_true fact381) (dec_true fact382) (dec_true fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨fact344, fact345⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
