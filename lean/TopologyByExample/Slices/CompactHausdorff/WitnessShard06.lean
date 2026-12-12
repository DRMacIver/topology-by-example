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
  propLogic85 _ _ _ Shared02.fact105 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3 : ¬(Countable (sp3)) :=
  have _h8 : Nonempty (ℕ → Bool) := condition0
  have _h9 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic85 _ _ _ Shared02.fact88 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem fact5 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic6 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem fact6 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic80 _ _ _ Shared03.fact206 fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem fact7 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem fact8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic36 _ _ _ fact7 fact5 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact9 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic80 _ _ _ Shared03.fact273 fact8 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact10 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem fact11 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact12 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact13 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h24 : Nonempty (ℕ → Bool) := condition0
  have _h25 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic79 _ _ _ fact12 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact14 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem fact15 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h28 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact14 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact16 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact17 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h31 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact16 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact18 : FirstCountableTopology (sp3) :=
  propLogic80 _ _ _ Shared03.fact226 fact7 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact19 : FrechetUrysohnSpace (sp3) :=
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact20 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact21 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact22 : SequentialSpace (sp3) :=
  propLogic86 _ _ _ _ _ _ _ _ _ Shared03.fact212 Shared03.fact230 Shared03.fact226 fact21 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact23 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact24 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic82 _ _ _ _ _ _ _ Shared03.fact212 Shared03.fact230 Shared03.fact251 fact23 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25 : TopologyByExample.RadialSpace (sp3) :=
  propLogic5 _ _ fact19 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact26 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem fact27 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact28 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic36 _ _ _ fact21 fact27 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact29 : SeqCompactSpace (sp3) :=
  propLogic80 _ _ _ Shared03.fact235 fact28 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact30 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h56 : Nonempty (ℕ → Bool) := condition0
  have _h57 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact31 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact32 : T2Space (sp3) :=
  propLogic80 _ _ _ Shared03.fact230 fact31 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact33 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic21 _ _ _ fact32 fact29 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact34 : ¬(PerfectlyNormalSpace (sp3)) :=
  have _h64 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact11 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact35 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ _ fact31 fact10 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact36 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  have _h69 : Nonempty (ℕ → Bool) := condition0
  have _h70 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic83 _ _ _ fact35 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact37 : ¬(CompletelyNormalSpace (sp3)) :=
  have _h73 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact10 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact38 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact39 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h78 : Nonempty (ℕ → Bool) := condition0
  have _h79 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic83 _ _ _ fact38 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact40 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h82 : Nonempty (ℕ → Bool) := condition0
  have _h83 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic85 _ _ _ Shared03.fact268 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact41 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem fact42 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact43 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic10 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h88 : Nonempty (ℕ → Bool) := condition0
  have _h89 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic79 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact45 : ¬(ExtremallyDisconnected (sp3)) :=
  have _h92 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic16 _ _ Shared02.fact103 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact46 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h95 : Nonempty (ℕ → Bool) := condition0
  have _h96 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic162 _ _ _ Shared02.fact104 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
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
  propLogic84 _ _ _ _ _ fact26 fact47 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact49 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact50 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h107 : Nonempty (ℕ → Bool) := condition0
  have _h108 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic79 _ _ _ fact49 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact51 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact52 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact53 : ¬(TopologyByExample.EberleinCompactSpace (sp3)) :=
  have _h113 : Nonempty (ℕ → Bool) := condition0
  have _h114 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic79 _ _ _ fact52 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact54 : ¬(TopologyByExample.CorsonCompactSpace (sp3)) :=
  have _h117 : Nonempty (ℕ → Bool) := condition0
  have _h118 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic79 _ _ _ fact51 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact55 : ¬(PreconnectedSpace (sp3)) :=
  have _h121 : Nonempty (ℕ → Bool) := condition0
  have _h122 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic85 _ _ _ Shared02.fact82 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact56 : CompactSpace (sp3) :=
  propLogic80 _ _ _ Shared03.fact212 fact26 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact57 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
private theorem fact58 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
private theorem fact59 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact60 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact61 : ¬(Finite (sp2)) :=
  propLogic99 _ _ _ fact60 («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact62 : ¬(Countable (sp2)) :=
  propLogic99 _ _ _ fact59 («conditional_rule.sum-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact63 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
private theorem fact64 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact65 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic99 _ _ _ fact64 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact66 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
private theorem fact67 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
private theorem fact68 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact69 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic32 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact70 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic36 _ _ _ fact66 fact69 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact71 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic101 _ _ _ fact70 Shared00.fact151 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact72 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
private theorem fact73 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact74 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact75 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic99 _ _ _ fact74 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact76 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic101 _ _ _ fact66 Shared00.fact114 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact77 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
private theorem fact78 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic101 _ _ _ fact77 Shared00.fact120 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact79 : T1Space TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
private theorem fact80 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ _ fact57 fact79 fact64 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact81 : ¬(FirstCountableTopology (sp2)) :=
  propLogic99 _ _ _ fact80 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact82 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ _ fact57 fact67 fact58 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact83 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)))
private theorem fact84 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic99 _ _ _ fact83 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact85 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact86 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact85 fact58 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact87 : ¬(SequentialSpace (sp2)) :=
  propLogic99 _ _ _ fact86 («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact88 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact89 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic99 _ _ _ fact88 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact90 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic99 _ _ _ fact82 («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact91 : ¬(SeqCompactSpace (sp2)) :=
  propLogic99 _ _ _ fact58 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact92 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
private theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic54 _ _ _ fact92 fact60 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact94 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic106 _ _ _ fact93 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact95 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic106 _ _ _ fact63 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact96 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic99 _ _ _ fact73 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact97 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ _ fact67 fact72 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact98 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic99 _ _ _ fact97 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact99 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic99 _ _ _ fact72 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact100 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact101 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic99 _ _ _ fact100 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact102 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic99 _ _ _ fact102 («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact104 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
private theorem fact105 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact104 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact106 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact105 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact107 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact106 fact73 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact108 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic99 _ _ _ fact107 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact109 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
private theorem fact110 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact109 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact111 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact110 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact112 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic51 _ _ _ fact57 fact67 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact113 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic10 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact114 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact112 fact113 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact115 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact116 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact111 fact115 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact117 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic99 _ _ _ fact116 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact118 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic51 _ _ _ fact57 fact67 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact119 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic6 _ _ fact118 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact120 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic26 _ _ _ _ fact119 fact67 fact93 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)))
private theorem fact121 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic99 _ _ _ fact120 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h240 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h239 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic2 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) fact72 h240
  exact h239
private theorem fact123 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic117 _ _ _ _ _ fact57 Shared00.fact109 fact122 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact124 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic97 _ _ _ Shared00.fact127 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact125 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact77 fact74 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact126 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic99 _ _ _ fact125 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact127 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic24 _ _ _ fact66 fact74 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact128 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic99 _ _ _ fact127 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty TopologyByExample.ContinuumCube := by
  have h253 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty TopologyByExample.Helly.Space := by
  have h255 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h255
private theorem fact131 : ¬(PreconnectedSpace (sp2)) :=
  have _h254 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h256 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic71 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact132 : CompactSpace (sp2) :=
  propLogic101 _ _ _ fact57 Shared00.fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact133 : T2Space (sp2) :=
  propLogic101 _ _ _ fact67 Shared00.fact129 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact134 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact135 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem fact136 : T2Space ℕ :=
  propLogic5 _ _ fact135 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem fact137 : T1Space ℕ :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
private theorem fact138 : T1Space (OnePoint (ℕ)) :=
  propLogic13 _ _ fact137 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact139 : T1Space (sp4) :=
  propLogic80 _ _ _ Shared01.fact104 fact138 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact140 : CompactSpace (OnePoint (ℕ)) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact141 : WeaklyLocallyCompactSpace ℕ :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact142 : T2Space (OnePoint (ℕ)) :=
  propLogic19 _ _ _ fact136 fact141 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact143 : Countable ℕ :=
  have h283 : Countable ℕ := inferInstance
  let : Countable ℕ := h283
  (by
    let X := ℕ
    let h_countable := h283
    exact (inferInstance))
private theorem fact144 : Countable (OnePoint (ℕ)) :=
  propLogic13 _ _ fact143 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact145 : ¬(Finite ℕ) :=
  have h287 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h287
  (by
    let X := ℕ
    let h_infinite := h287
    exact (Infinite.not_finite))
private theorem fact146 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic15 _ _ fact145 («conditional_rule.one-point-compactification-finite» (X := (ℕ)))
private theorem fact147 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  propLogic172 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact79 Shared01.fact83 Shared01.fact87 Shared01.fact89 fact140 fact142 fact144 fact146 («conditional_rule.product-not-linearly-orderable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact148 : ¬(Finite (sp4)) :=
  propLogic24 _ _ _ fact139 fact147 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (sp4)))
private theorem fact149 : CompactSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact79 fact140 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact150 : T2Space (sp4) :=
  propLogic80 _ _ _ Shared01.fact83 fact142 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact151 : ¬(Countable (sp4)) :=
  propLogic37 _ _ _ _ fact149 fact150 fact147 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (sp4)))
private theorem fact152 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic6 _ _ fact143 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact153 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic6 _ _ fact152 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem fact154 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic13 _ _ fact153 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem fact155 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic80 _ _ _ Shared01.fact77 fact154 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))) (h1 := h1) (h2 := h2))
private theorem fact156 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem fact157 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic20 _ _ _ _ fact141 fact136 fact156 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem fact158 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic80 _ _ _ Shared01.fact118 fact157 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact159 : ZeroDimensionalSpace ℕ :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem fact160 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic70 _ _ _ fact159 fact141 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact161 : ZeroDimensionalSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact119 fact160 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact162 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic173 _ _ _ _ _ fact149 fact150 fact161 fact147 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (sp4)))
private theorem fact163 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact164 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ fact163 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
private theorem fact165 : TopologicalSpace.SeparableSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact87 fact164 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact166 : ∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact165 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h330 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h329 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic174 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact143 fact134 h330
    exact h329
private theorem fact168 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact169 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic13 _ _ fact168 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h335 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h328 : FirstCountableTopology (OnePoint (ℕ)) := propLogic110 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact167 fact169 h335
    exact h328
private theorem fact171 : FirstCountableTopology (sp4) :=
  propLogic80 _ _ _ Shared01.fact97 fact170 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact172 : FrechetUrysohnSpace (sp4) :=
  propLogic5 _ _ fact171 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)))
private theorem fact173 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem fact174 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic175 _ _ _ _ fact136 fact141 fact173 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact175 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic23 _ _ _ _ fact140 fact142 fact174 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem fact176 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem fact177 : SequentialSpace (sp4) :=
  propLogic86 _ _ _ _ _ _ _ _ _ Shared01.fact79 Shared01.fact83 Shared01.fact97 fact176 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact178 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic5 _ _ fact143 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem fact179 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ fact178 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem fact180 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
private theorem fact181 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic82 _ _ _ _ _ _ _ Shared01.fact79 Shared01.fact83 Shared01.fact94 fact180 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact182 : TopologyByExample.RadialSpace (sp4) :=
  propLogic5 _ _ fact172 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact183 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact184 : SecondCountableTopology ℕ :=
  propLogic5 _ _ fact183 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact185 : FirstCountableTopology ℕ :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
private theorem fact186 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic91 _ _ fact185 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem fact187 : SeqCompactSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact116 fact186 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact188 : ¬(CompactSpace ℕ) :=
  propLogic22 _ _ _ fact134 fact145 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem fact189 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic53 _ _ fact188 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty TopologyByExample.DoubleArrow := by
  have h374 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h374
private theorem fact191 : ¬(DiscreteTopology (sp4)) :=
  have _h375 : Nonempty TopologyByExample.DoubleArrow := condition190
  propLogic16 _ _ fact189 («conditional_rule.product-discrete-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact192 : ¬(TopologyByExample.SequentiallyDiscreteSpace (sp4)) :=
  propLogic30 _ _ _ fact177 fact191 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (sp4)))
private theorem fact193 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  propLogic34 _ _ _ fact139 fact192 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (sp4)) (h2 := h2))
private theorem fact194 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic21 _ _ _ fact150 fact187 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact195 : NormalSpace (OnePoint (ℕ)) :=
  propLogic90 _ _ _ _ fact136 fact141 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact196 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic45 _ _ _ _ fact144 fact138 fact195 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem fact197 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic176 _ _ _ _ _ _ _ _ fact134 fact143 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
private theorem fact198 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
private theorem fact199 : PerfectlyNormalSpace (sp4) :=
  propLogic177 _ _ _ _ _ _ _ _ Shared01.fact79 Shared01.fact83 Shared01.fact111 fact140 fact142 fact196 fact198 («conditional_rule.product-compact-perfectly-normal-second-countable-second» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact200 : LindelofSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (OnePoint (ℕ))))
private theorem fact201 : LindelofSpace (sp4) :=
  propLogic178 _ _ _ _ _ Shared01.fact79 fact200 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact202 : HereditarilyLindelofSpace (sp4) :=
  propLogic32 _ _ _ fact201 fact199 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (sp4)))
private theorem fact203 : RegularSpace (OnePoint (ℕ)) :=
  propLogic90 _ _ _ _ fact136 fact141 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
private theorem fact204 : RegularSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact114 fact203 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact205 : TopologyByExample.HereditarilyParacompactSpace (sp4) :=
  propLogic51 _ _ _ fact202 fact204 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (sp4)))
private theorem fact206 : CompletelyNormalSpace (sp4) :=
  propLogic6 _ _ fact199 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (sp4)))
private theorem fact207 : TopologyByExample.HereditarilySeparableSpace (sp4) :=
  propLogic179 _ _ _ _ _ Shared01.fact93 fact198 («conditional_rule.product-hereditarily-separable-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact208 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  propLogic35 _ _ _ _ _ fact149 fact150 fact171 fact151 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h416 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h415 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic5 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact134 h416
    exact h415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h417 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h414 : CompletelyNormalSpace ℕ := propLogic6 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact209 h417
    exact h414
private theorem fact211 : ¬(TopologyByExample.ContainsBetaNat ℕ) :=
  propLogic29 _ _ fact210 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic16 _ _ fact211 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (ℕ)))
private theorem fact213 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic33 _ _ _ _ _ fact140 fact142 fact146 fact212 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact214 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (OnePoint (ℕ))))
private theorem fact215 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h422 : Nonempty TopologyByExample.DoubleArrow := condition190
  propLogic16 _ _ fact214 («conditional_rule.product-extremally-disconnected-second-factor» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact216 : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogic90 _ _ _ _ fact136 fact141 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
private theorem fact217 : CompletelyRegularSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact85 fact216 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact218 : ¬(TopologyByExample.FSpace (sp4)) :=
  propLogic145 _ _ _ _ fact217 fact166 fact215 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (sp4)) (h3 := h3))
private theorem fact219 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  propLogic12 _ _ _ fact206 fact162 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (sp4)))
private theorem fact220 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  propLogic12 _ _ _ fact166 fact162 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (sp4)) (h2 := h2))
private theorem fact221 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  propLogic24 _ _ _ fact165 fact162 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (sp4)))
private theorem fact222 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact223 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic13 _ _ fact222 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact224 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic47 _ _ _ fact223 fact138 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact225 : TotallyDisconnectedSpace (sp4) :=
  propLogic80 _ _ _ Shared01.fact117 fact224 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.DoubleArrow)) (Y := (OnePoint (ℕ))))
private theorem fact226 : ¬(PreconnectedSpace (sp4)) :=
  propLogic24 _ _ _ fact225 fact191 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (sp4)))
private theorem fact227 : ¬(Finite (sp5)) :=
  have _h447 : Nonempty (ℕ → Bool) := condition0
  have _h448 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic85 _ _ _ Shared02.fact105 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact228 : ¬(Countable (sp5)) :=
  have _h451 : Nonempty (ℕ → Bool) := condition0
  have _h452 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic85 _ _ _ Shared02.fact88 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact229 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h455 : Nonempty (ℕ → Bool) := condition0
  have _h456 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic79 _ _ _ fact64 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact230 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic80 _ _ _ Shared03.fact273 fact70 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact231 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h461 : Nonempty (ℕ → Bool) := condition0
  have _h462 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic79 _ _ _ fact74 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact232 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact92 fact66 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact233 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact232 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact234 : ¬(FirstCountableTopology (sp5)) :=
  have _h469 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact80 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact235 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h473 : Nonempty (ℕ → Bool) := condition0
  have _h474 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic83 _ _ _ fact82 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact236 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact237 : ¬(SequentialSpace (sp5)) :=
  have _h478 : Nonempty (ℕ → Bool) := condition0
  have _h479 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic83 _ _ _ fact86 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact238 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h482 : Nonempty (ℕ → Bool) := condition0
  have _h483 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic83 _ _ _ fact88 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact239 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h487 : Nonempty (ℕ → Bool) := condition0
  have _h488 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic180 _ _ _ fact63 («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact240 : T2Space (sp5) :=
  propLogic80 _ _ _ Shared03.fact230 fact67 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact241 : ¬(SeqCompactSpace (sp5)) :=
  propLogic8 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact242 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h494 : Nonempty (ℕ → Bool) := condition0
  have _h495 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic120 _ _ _ Shared02.fact112 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact243 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h498 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact73 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact244 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h501 : Nonempty (ℕ → Bool) := condition0
  have _h502 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic83 _ _ _ fact97 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact245 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h505 : Nonempty (ℕ → Bool) := condition0
  propLogic16 _ _ fact72 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact246 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h508 : Nonempty (ℕ → Bool) := condition0
  have _h509 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic83 _ _ _ fact100 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact247 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h512 : Nonempty (ℕ → Bool) := condition0
  have _h513 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic85 _ _ _ Shared03.fact268 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h516 : Nonempty (ℕ → Bool) := condition0
  have _h517 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic79 _ _ _ fact107 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact249 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h520 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic16 _ _ Shared02.fact103 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact250 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h523 : Nonempty (ℕ → Bool) := condition0
  have _h524 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic162 _ _ _ Shared02.fact104 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact251 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h527 : Nonempty (ℕ → Bool) := condition0
  have _h528 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic84 _ _ _ _ _ fact57 fact122 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact252 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact99 fact92 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact253 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h533 : Nonempty (ℕ → Bool) := condition0
  have _h534 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic79 _ _ _ fact125 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact254 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h537 : Nonempty (ℕ → Bool) := condition0
  have _h538 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic79 _ _ _ fact127 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact255 : ¬(PreconnectedSpace (sp5)) :=
  have _h541 : Nonempty (ℕ → Bool) := condition0
  have _h542 : Nonempty TopologyByExample.ContinuumCube := condition129
  propLogic85 _ _ _ Shared02.fact82 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact256 : CompactSpace (sp5) :=
  propLogic80 _ _ _ Shared03.fact212 fact57 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact257 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h549 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * -
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h548 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic5 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) fact167 h549
    exact h548
private theorem fact259 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic25 _ _ _ fact186 fact146 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact260 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic89 _ _ _ _ fact210 fact136 fact141 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact261 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic51 _ _ _ fact140 fact257 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem fact262 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic181 _ _ _ _ _ fact140 fact142 fact174 fact223 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact263 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic6 _ _ fact262 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact264 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic24 _ _ _ fact224 fact189 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact265 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact266 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact265 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := by
  have h568 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  exact h568
private theorem fact268 : ¬(Finite (sp0)) :=
  have _h567 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h569 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact266 («conditional_rule.product-finite» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact269 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact270 : ¬(Countable (sp0)) :=
  have _h574 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h575 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact269 («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact271 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic32 _ _ _ fact5 Shared03.fact346 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) (h1 := h1) (h2 := h2))
private theorem fact272 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic32 _ _ _ fact8 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h582 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h583 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact12 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact274 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h586 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic16 _ _ fact14 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact275 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h589 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic16 _ _ fact16 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact276 : ¬(FirstCountableTopology (sp0)) :=
  have _h592 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  propLogic16 _ _ Shared03.fact358 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact277 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h596 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h597 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic98 _ _ _ Shared03.fact360 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact278 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact279 : SequentialSpace (sp0) :=
  propLogic100 _ _ _ _ _ _ _ _ _ fact26 fact31 fact7 Shared03.fact361 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact280 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic102 _ _ _ _ _ _ _ fact26 fact31 fact23 Shared03.fact355 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact281 : SeqCompactSpace (sp0) :=
  propLogic32 _ _ _ fact28 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact282 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact31 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact283 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact284 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic30 _ _ _ fact21 fact283 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact285 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic34 _ _ _ fact282 fact284 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact286 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h615 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h616 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic106 _ _ _ fact285 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact287 : T2Space (sp0) :=
  propLogic32 _ _ _ fact31 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact288 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic21 _ _ _ fact287 fact281 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact289 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h623 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic16 _ _ fact11 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact290 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h626 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h627 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic107 _ _ _ fact35 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact291 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h630 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic16 _ _ fact10 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact292 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h633 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h634 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic107 _ _ _ fact38 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact293 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact294 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic46 _ _ _ _ fact293 fact31 fact43 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact295 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h641 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h642 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact294 («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h645 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h646 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact297 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
private theorem fact298 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact297 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact299 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact300 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact301 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ _ fact299 fact300 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact302 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h657 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic16 _ _ fact301 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact303 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic29 _ _ fact5 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact304 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic33 _ _ _ _ _ fact26 fact31 fact266 fact303 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4))
private theorem fact305 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h664 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h665 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic107 _ _ _ fact304 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact306 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h668 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h669 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic108 _ _ _ _ _ fact26 fact47 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact307 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h672 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h673 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact49 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact308 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h676 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h677 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact52 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact309 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h680 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1
  have _h681 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := condition267
  propLogic99 _ _ _ fact51 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact310 : PreconnectedSpace (sp0) :=
  propLogic32 _ _ _ fact299 Shared03.fact351 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact311 : CompactSpace (sp0) :=
  propLogic32 _ _ _ fact26 Shared03.fact349 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact312 : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact313 : ¬(Finite (sp1)) :=
  have _h690 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h691 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact60 («conditional_rule.product-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact314 : ¬(Countable (sp1)) :=
  have _h694 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h695 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact59 («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact315 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h698 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h699 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact64 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact316 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic32 _ _ _ fact70 Shared00.fact151 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact317 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h704 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h705 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact74 («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact318 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic32 _ _ _ fact66 Shared00.fact114 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact319 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp1)))
private theorem fact320 : ¬(FirstCountableTopology (sp1)) :=
  have _h712 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic16 _ _ fact80 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact321 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h716 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h717 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic107 _ _ _ fact82 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact322 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic3 _ _ fact321 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact323 : ¬(SequentialSpace (sp1)) :=
  have _h721 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h722 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic107 _ _ _ fact86 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact324 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h725 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h726 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic107 _ _ _ fact88 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact325 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h730 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h731 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic146 _ _ _ fact63 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact326 : T2Space (sp1) :=
  propLogic32 _ _ _ fact67 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact327 : ¬(SeqCompactSpace (sp1)) :=
  propLogic8 _ _ _ fact325 fact326 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact328 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h737 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h738 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic106 _ _ _ fact93 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact329 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h741 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic16 _ _ fact73 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact330 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h744 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h745 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic107 _ _ _ fact97 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact331 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h748 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic16 _ _ fact72 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact332 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h751 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h752 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic107 _ _ _ fact100 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact333 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h755 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h756 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact102 («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h759 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h760 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact107 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact335 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h763 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic16 _ _ fact116 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact336 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h766 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h767 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic107 _ _ _ fact120 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact337 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h770 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h771 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic108 _ _ _ _ _ fact57 fact122 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact338 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h774 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h775 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic97 _ _ _ Shared00.fact127 («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact339 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h778 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h779 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact125 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact340 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h782 : Nonempty TopologyByExample.ContinuumCube := condition129
  have _h783 : Nonempty TopologyByExample.Helly.Space := condition130
  propLogic99 _ _ _ fact127 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact341 : PreconnectedSpace (sp1) :=
  propLogic32 _ _ _ fact111 Shared00.fact112 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact342 : CompactSpace (sp1) :=
  propLogic32 _ _ _ fact57 Shared00.fact109 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact343 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem fact344 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem fact345 : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact346 : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic37 _ _ _ _ fact343 fact344 fact345 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact347 : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact348 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact349 : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogic49 _ _ _ _ fact343 fact344 fact348 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact350 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic36 _ _ _ fact348 fact349 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact351 : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem fact352 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact353 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic10 _ _ _ fact343 fact352 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact354 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact355 : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact348 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact356 : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact357 : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact356 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact358 : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact355 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact359 : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact360 : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic36 _ _ _ fact356 fact359 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact361 : T1Space TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact344 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact362 : ¬(DiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact363 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic17 _ _ _ fact355 fact362 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact364 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic34 _ _ _ fact361 fact363 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact365 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem fact366 : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic32 _ _ _ fact365 fact344 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact367 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic29 _ _ fact366 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact368 : SigmaCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact369 : LindelofSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact368 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact370 : ¬(HereditarilyLindelofSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact371 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic30 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact372 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact373 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic35 _ _ _ _ _ fact343 fact344 fact348 fact346 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact374 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem fact375 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact376 : ¬(IndiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic2 _ _ fact375 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact377 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic10 _ _ _ fact374 fact376 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact378 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic12 _ _ _ fact374 fact375 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact379 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic33 _ _ _ _ _ fact343 fact344 fact347 fact367 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h4 := h4))
private theorem fact380 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact381 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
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
theorem witness21 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact61, fact62, fact65, fact71, fact75, fact76, fact78, fact81, fact84, fact87, fact89, fact90, fact91, fact94, fact95, fact96, fact98, fact99, fact101, fact103, fact108, fact117, fact121, fact123, fact124, fact126, fact128, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact61) (dec_false fact62) (dec_false fact65) (dec_true fact71) (dec_false fact75) (dec_true fact76) (dec_true fact78) (dec_false fact81) (dec_false fact84) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact108) (dec_false fact117) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact126) (dec_false fact128) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact132, fact133⟩, realises21⟩
-- 0011011111111101111010000000: product(double-arrow, one-point-compactification(discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(Finite ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (Cardinal.mk ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (∀ S : Set (Set ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (FrechetUrysohnSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SequentialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (SeqCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (CompletelyNormalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), @OrderTopology ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))))) := ⟨fact148, fact151, fact155, fact158, fact162, fact165, fact166, fact171, fact172, fact177, fact181, fact182, fact187, fact193, fact194, fact199, fact205, fact206, fact207, fact208, fact161, fact215, fact218, fact147, fact219, fact220, fact221, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow ((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))) = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  Core.mk_realises 1556460 (dec_false fact148) (dec_false fact151) (dec_true fact155) (dec_true fact158) (dec_false fact162) (dec_true fact165) (dec_true fact166) (dec_true fact171) (dec_true fact172) (dec_true fact177) (dec_true fact181) (dec_true fact182) (dec_true fact187) (dec_true fact193) (dec_false fact194) (dec_true fact199) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_false fact208) (dec_true fact161) (dec_false fact215) (dec_false fact218) (dec_false fact147) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1556460 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) × (OnePoint (ℕ))), inferInstance, ⟨fact149, fact150⟩, realises59⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact236, fact237, fact238, fact235, fact241, fact242, fact239, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact235) (dec_false fact241) (dec_true fact242) (dec_true fact239) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact256, fact240⟩, realises94⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact146, fact144, fact154, fact157, fact257, fact164, fact169, fact170, fact175, fact176, fact180, fact258, fact186, fact259, fact212, fact196, fact174, fact260, fact179, fact223, fact160, fact214, fact213, fact167, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact146) (dec_true fact144) (dec_true fact154) (dec_true fact157) (dec_true fact257) (dec_true fact164) (dec_true fact169) (dec_true fact170) (dec_true fact175) (dec_true fact176) (dec_true fact180) (dec_true fact258) (dec_true fact186) (dec_true fact259) (dec_false fact212) (dec_true fact196) (dec_true fact174) (dec_true fact260) (dec_true fact179) (dec_true fact223) (dec_true fact160) (dec_false fact214) (dec_false fact213) (dec_true fact167) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact140, fact142⟩, realises128⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact268, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact278, fact279, fact280, fact277, fact281, fact286, fact288, fact289, fact290, fact291, fact292, fact295, fact296, fact302, fact305, fact306, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact268) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_false fact277) (dec_true fact281) (dec_true fact286) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact295) (dec_false fact296) (dec_false fact302) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact311, fact287⟩, realises135⟩
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact266, fact269, fact5, fact8, fact12, fact14, fact16, fact7, fact20, fact21, fact23, fact312, fact28, fact285, fact303, fact11, fact35, fact10, fact38, fact294, fact43, fact301, fact304, fact47, fact49, fact52, fact51, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact266) (dec_false fact269) (dec_true fact5) (dec_true fact8) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true fact7) (dec_true fact20) (dec_true fact21) (dec_true fact23) (dec_true fact312) (dec_true fact28) (dec_true fact285) (dec_false fact303) (dec_false fact11) (dec_false fact35) (dec_false fact10) (dec_false fact38) (dec_false fact294) (dec_false fact43) (dec_false fact301) (dec_false fact304) (dec_false fact47) (dec_false fact49) (dec_false fact52) (dec_false fact51) (dec_true fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact26, fact31⟩, realises143⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact322, fact323, fact324, fact321, fact327, fact328, fact325, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact321) (dec_false fact327) (dec_true fact328) (dec_true fact325) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact342, fact326⟩, realises151⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨Shared01.fact60, Shared01.fact49, Shared01.fact37, Shared01.fact47, Shared01.fact71, Shared01.fact68, Shared01.fact51, Shared01.fact50, Shared01.fact62, Shared01.fact61, Shared01.fact52, Shared01.fact67, Shared01.fact74, Shared01.fact56, Shared01.fact46, Shared01.fact72, Shared01.fact66, Shared01.fact41, Shared01.fact69, Shared01.fact73, Shared01.fact75, Shared01.fact58, Shared01.fact59, Shared01.fact40, Shared01.fact54, Shared01.fact55, Shared01.fact48, Shared01.fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false Shared01.fact60) (dec_false Shared01.fact49) (dec_false Shared01.fact37) (dec_true Shared01.fact47) (dec_false Shared01.fact71) (dec_false Shared01.fact68) (dec_false Shared01.fact51) (dec_false Shared01.fact50) (dec_false Shared01.fact62) (dec_false Shared01.fact61) (dec_false Shared01.fact52) (dec_true Shared01.fact67) (dec_true Shared01.fact74) (dec_true Shared01.fact56) (dec_false Shared01.fact46) (dec_false Shared01.fact72) (dec_false Shared01.fact66) (dec_true Shared01.fact41) (dec_false Shared01.fact69) (dec_false Shared01.fact73) (dec_false Shared01.fact75) (dec_false Shared01.fact58) (dec_false Shared01.fact59) (dec_true Shared01.fact40) (dec_false Shared01.fact54) (dec_false Shared01.fact55) (dec_false Shared01.fact48) (dec_true Shared01.fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨Shared01.fact39, Shared01.fact42⟩, realises162⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨fact60, fact59, fact64, fact70, fact74, fact66, fact77, fact80, fact83, fact86, fact88, fact82, fact58, fact93, fact63, fact73, fact97, fact72, fact100, fact102, fact107, fact116, fact120, fact122, fact92, fact125, fact127, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false fact60) (dec_false fact59) (dec_false fact64) (dec_true fact70) (dec_false fact74) (dec_true fact66) (dec_true fact77) (dec_false fact80) (dec_false fact83) (dec_false fact86) (dec_false fact88) (dec_false fact82) (dec_false fact58) (dec_true fact93) (dec_true fact63) (dec_false fact73) (dec_false fact97) (dec_false fact72) (dec_false fact100) (dec_false fact102) (dec_false fact107) (dec_false fact116) (dec_false fact120) (dec_false fact122) (dec_true fact92) (dec_false fact125) (dec_false fact127) (dec_true fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨fact57, fact67⟩, realises166⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact347, fact346, fact349, fact350, fact353, fact354, fact351, fact348, fact355, fact356, fact357, fact358, fact360, fact364, fact367, fact371, fact365, fact366, fact372, fact373, fact377, fact378, fact379, fact345, fact352, fact380, fact381, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact347) (dec_false fact346) (dec_true fact349) (dec_true fact350) (dec_false fact353) (dec_false fact354) (dec_false fact351) (dec_true fact348) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_true fact360) (dec_true fact364) (dec_false fact367) (dec_false fact371) (dec_true fact365) (dec_true fact366) (dec_false fact372) (dec_false fact373) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact345) (dec_false fact352) (dec_true fact380) (dec_true fact381) (dec_true fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨fact343, fact344⟩, realises175⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
