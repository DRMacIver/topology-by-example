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
private theorem fact0 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
private theorem fact1 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact2 : ¬(Finite TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact3 : ¬(Countable TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact4 : Cardinal.mk TopologyByExample.ConeLexicographicSquare = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.coneLexicographicSquare
private theorem fact5 : Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum :=
  propLogic1 _ _ fact4 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1))
private theorem fact6 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
private theorem fact7 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
private theorem fact8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare :=
  propLogic26 _ _ _ _ fact6 fact7 fact5 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)) (h3 := h3))
private theorem fact9 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
private theorem fact10 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact12 : ¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConeLexicographicSquare.not_countableChainCondition
private theorem fact13 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
private theorem fact14 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact13 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact15 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact16 : TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact17 : TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact18 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact19 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic15 _ _ _ fact15 fact18 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact20 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact21 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
private theorem fact22 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
private theorem fact23 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic16 _ _ _ fact21 fact22 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact24 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact23 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact25 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic31 _ _ _ fact15 fact24 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact26 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare :=
  propLogic34 _ _ _ fact20 fact25 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ConeLexicographicSquare)) (h2 := h2))
private theorem fact27 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact28 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ _ fact7 fact9 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact29 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact30 : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact31 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic51 _ _ _ _ fact30 fact7 fact23 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact32 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
private theorem fact33 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ fact32 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact34 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact35 : ¬(PreirreducibleSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact36 : ¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare) :=
  propLogic21 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact37 : ¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic27 _ _ _ _ _ fact6 fact7 fact2 fact27 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConeLexicographicSquare)) (h4 := h4))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact38 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := by
  have h58 : (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := by
    clear * - 
    let X : Type _ := TopologyByExample.ConeLexicographicSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)
  have h57 : ¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) (∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder) fact9 h58
  exact h57
private theorem fact39 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact40 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.CompactHausdorff.coneLexicographicSquare_not_corsonCompact
private theorem fact41 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact42 : CompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.compactSpace
private theorem fact43 : T2Space TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.t2Space
private theorem fact44 : ¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder) := TopologyByExample.ConnectedEberleinComb.not_linearlyOrderable
private theorem fact45 : ¬(Countable TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic46 _ _ _ _ fact42 fact43 fact44 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact46 : ¬(Finite TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact47 : FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.firstCountableTopology
private theorem fact48 : Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum :=
  propLogic41 _ _ _ _ fact42 fact43 fact47 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact49 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic26 _ _ _ _ fact42 fact43 fact48 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h3 := h3))
private theorem fact50 : ¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConnectedEberleinComb.not_countableChainCondition
private theorem fact51 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic16 _ _ _ fact42 fact51 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact53 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact54 : FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact55 : SequentialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact56 : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact57 : TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact58 : CountablyCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact59 : SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic15 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact60 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic23 _ _ _ fact59 fact46 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h2 := h2))
private theorem fact61 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.hereditarilyParacompactSpace
private theorem fact62 : CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic33 _ _ _ fact61 fact43 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact63 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact64 : SigmaCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic7 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact65 : LindelofSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact66 : ¬(HereditarilyLindelofSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact67 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic31 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic12 _ _ fact53 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact69 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic35 _ _ _ _ _ fact42 fact43 fact47 fact45 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact70 : PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.preconnectedSpace
private theorem fact71 : ¬(PreirreducibleSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact72 : ¬(IndiscreteTopology TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact73 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic16 _ _ _ fact70 fact72 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact74 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic21 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact75 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space) :=
  propLogic27 _ _ _ _ _ fact42 fact43 fact46 fact63 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ConnectedEberleinComb.Space)) (h4 := h4))
private theorem fact76 : TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space := TopologyByExample.ConnectedEberleinComb.eberleinCompactSpace
private theorem fact77 : TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space :=
  propLogic1 _ _ fact76 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedEberleinComb.Space)))
private theorem fact78 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
private theorem fact79 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
private theorem fact80 : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogic50 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact81 : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact82 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
private theorem fact83 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic37 _ _ fact82 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact84 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
private theorem fact85 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
private theorem fact86 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact87 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic33 _ _ _ fact85 fact86 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact88 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogic15 _ _ _ fact84 fact87 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
private theorem fact89 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
private theorem fact90 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact90 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact92 : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
private theorem fact93 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ _ fact78 fact85 fact83 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
private theorem fact94 : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogic39 _ _ _ _ fact78 fact85 fact79 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact95 : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact94 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.ContinuumCube)))
private theorem fact96 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact97 : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact96 fact79 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact98 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) :=
  propLogic20 _ _ fact82 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact99 : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
private theorem fact100 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic47 _ _ _ fact99 fact81 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact101 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ _ fact85 fact89 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact102 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
private theorem fact103 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic46 _ _ _ _ fact78 fact85 fact79 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact104 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
private theorem fact105 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact104 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact106 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact107 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact106 fact90 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact108 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
private theorem fact109 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic7 _ _ fact108 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact110 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact111 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact78 fact85 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
private theorem fact112 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact113 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic50 _ _ _ fact111 fact112 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact114 : ¬(PreirreducibleSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact113 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact115 : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact110 fact114 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.ContinuumCube)))
private theorem fact116 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact78 fact85 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
private theorem fact117 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
private theorem fact118 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ _ fact117 fact85 fact100 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h184 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * - 
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h183 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogic0 (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) fact89 h184
  exact h183
private theorem fact120 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic21 _ _ _ fact92 fact91 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
private theorem fact121 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact84 fact91 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact122 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact123 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
private theorem fact124 : T2Space ℕ :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
private theorem fact125 : T1Space ℕ :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
private theorem fact126 : T1Space (OnePoint (ℕ)) :=
  propLogic135 _ _ fact125 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
private theorem fact127 : ¬(Finite ℕ) :=
  have h203 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h203
  (by
    let X := ℕ
    let h_infinite := h203
    exact (Infinite.not_finite))
private theorem fact128 : ¬(CompactSpace ℕ) :=
  propLogic18 _ _ _ fact122 fact127 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
private theorem fact129 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic74 _ _ fact128 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
private theorem fact130 : ¬(AlexandrovDiscrete (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact126 fact129 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact131 : ¬(Finite (OnePoint (ℕ))) :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (OnePoint (ℕ))))
private theorem fact132 : Countable ℕ :=
  have h210 : Countable ℕ := inferInstance
  let : Countable ℕ := h210
  (by
    let X := ℕ
    let h_countable := h210
    exact (inferInstance))
private theorem fact133 : Countable (OnePoint (ℕ)) :=
  propLogic135 _ _ fact132 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact134 : Cardinal.mk ℕ < Cardinal.continuum :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ)))
private theorem fact135 : Cardinal.mk ℕ ≤ Cardinal.continuum :=
  propLogic1 _ _ fact134 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (ℕ)) (h1 := h1))
private theorem fact136 : Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum :=
  propLogic135 _ _ fact135 («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (ℕ)))
private theorem fact137 : WeaklyLocallyCompactSpace ℕ :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
private theorem fact138 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
private theorem fact139 : SecondCountableTopology ℕ :=
  propLogic2 _ _ _ fact123 fact138 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℕ)))
private theorem fact140 : TopologyByExample.WeightAtMostContinuum ℕ :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (ℕ)))
private theorem fact141 : TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ)) :=
  propLogic136 _ _ _ _ fact137 fact124 fact140 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (ℕ)))
private theorem fact142 : CompactSpace (OnePoint (ℕ)) :=
  propLogic89 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
private theorem fact143 : T2Space (OnePoint (ℕ)) :=
  propLogic90 _ _ _ fact124 fact137 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
private theorem fact144 : TopologyByExample.HereditarilyParacompactSpace ℕ :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ)))
private theorem fact145 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ)) :=
  propLogic156 _ _ _ _ fact124 fact137 fact144 («conditional_rule.one-point-compactification-hereditarily-paracompact» (X := (ℕ)))
private theorem fact146 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
private theorem fact147 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic135 _ _ fact146 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact148 : TopologyByExample.EberleinCompactSpace (OnePoint (ℕ)) :=
  propLogic157 _ _ _ _ _ fact142 fact143 fact145 fact147 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-scattered-implies-eberlein-compact» (X := (OnePoint (ℕ))))
private theorem fact149 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact138 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
private theorem fact150 : ∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic135 _ _ fact149 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (ℕ)))
private theorem fact151 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic15 _ _ _ fact148 fact150 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact152 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic135 _ _ fact138 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h252 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * - 
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h251 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic158 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact132 fact122 h252
    exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : FirstCountableTopology (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h253 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1 h2
      first
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology (OnePoint (ℕ)))
    have h250 : FirstCountableTopology (OnePoint (ℕ)) := propLogic59 (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology (OnePoint (ℕ))) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact153 fact150 h253
    exact h250
private theorem fact155 : FrechetUrysohnSpace (OnePoint (ℕ)) :=
  propLogic19 _ _ _ _ fact142 fact143 fact145 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (ℕ))))
private theorem fact156 : SequentialSpace (OnePoint (ℕ)) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (ℕ))))
private theorem fact157 : TopologyByExample.HereditarilySeparableSpace ℕ :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ)))
private theorem fact158 : TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ)) :=
  propLogic135 _ _ fact157 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (ℕ)))
private theorem fact159 : TopologyByExample.CountablyTightSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact158 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := by
  first
  | infer_instance
  |
    have h265 : (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint (ℕ))) := by
      clear * - 
      let X : Type _ := OnePoint (ℕ)
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint (ℕ)))
    have h264 : TopologyByExample.RadialSpace (OnePoint (ℕ)) := propLogic7 (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint (ℕ))) fact153 h265
    exact h264
private theorem fact161 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℕ)))
private theorem fact162 : SeqCompactSpace (OnePoint (ℕ)) :=
  propLogic93 _ _ fact161 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (ℕ)))
private theorem fact163 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (ℕ))) :=
  propLogic22 _ _ _ fact155 fact129 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact164 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ)) :=
  propLogic34 _ _ _ fact126 fact163 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (OnePoint (ℕ))) (h2 := h2))
private theorem fact165 : PerfectlyNormalSpace ℕ :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ)))
private theorem fact166 : CompletelyNormalSpace ℕ :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ)))
private theorem fact167 : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogic96 _ _ _ _ fact166 fact124 fact137 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
private theorem fact168 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ))) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (OnePoint (ℕ))))
private theorem fact169 : NormalSpace (OnePoint (ℕ)) :=
  propLogic139 _ _ _ _ fact124 fact137 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
private theorem fact170 : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ _ fact133 fact126 fact169 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
private theorem fact171 : ZeroDimensionalSpace ℕ :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
private theorem fact172 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic97 _ _ _ fact171 fact137 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact173 : ¬(ExtremallyDisconnected (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact143 fact163 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (ℕ))))
private theorem fact174 : ¬(TopologyByExample.FSpace (OnePoint (ℕ))) :=
  propLogic27 _ _ _ _ _ fact142 fact143 fact131 fact168 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (OnePoint (ℕ))) (h4 := h4))
private theorem fact175 : TopologyByExample.DyadicSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ _ fact142 fact151 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (OnePoint (ℕ))))
private theorem fact176 : TopologyByExample.CorsonCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (ℕ))))
private theorem fact177 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic25 _ _ _ fact147 fact126 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
private theorem fact178 : ¬(PreconnectedSpace (OnePoint (ℕ))) :=
  propLogic8 _ _ _ fact177 fact129 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
private theorem fact179 : ¬(SecondCountableTopology (sp4)) :=
  have _h304 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact1 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact180 : ¬(Finite (sp4)) :=
  propLogic12 _ _ fact179 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp4)))
private theorem fact181 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact182 : ¬(Countable (sp4)) :=
  have _h308 : Nonempty (ℕ → Bool) := inferInstance
  have _h309 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic87 _ _ _ fact181 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact183 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
private theorem fact184 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact183 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
private theorem fact185 : Cardinal.mk (sp4) ≤ Cardinal.continuum :=
  propLogic141 _ _ _ fact184 fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)) (h1 := h1) (h2 := h2))
private theorem fact186 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact173 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
private theorem fact187 : TopologyByExample.WeightAtMostContinuum (sp4) :=
  propLogic141 _ _ _ fact186 fact8 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h320 : Nonempty (ℕ → Bool) := inferInstance
  have _h321 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact11 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact189 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h324 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact0 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact190 : ¬(∀ S : Set (Set (sp4)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h327 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact12 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact191 : FirstCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact163 («conditional_rule.countable-power-first-countable» (X := (Bool)))
private theorem fact192 : FirstCountableTopology (sp4) :=
  propLogic141 _ _ _ fact191 fact13 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact193 : FrechetUrysohnSpace (sp4) :=
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp4)))
private theorem fact194 : CompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact149 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact195 : T2Space (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact169 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact196 : SequentialSpace (sp4) :=
  propLogic159 _ _ _ _ _ _ _ _ _ fact194 fact195 fact191 fact15 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact197 : SecondCountableTopology (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact162 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact198 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
private theorem fact199 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
private theorem fact200 : TopologyByExample.CountablyTightSpace (sp4) :=
  propLogic160 _ _ _ _ _ _ _ fact194 fact195 fact199 fact16 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact201 : TopologyByExample.RadialSpace (sp4) :=
  propLogic7 _ _ fact193 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp4)))
private theorem fact202 : SeqCompactSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact167 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
private theorem fact203 : SeqCompactSpace (sp4) :=
  propLogic141 _ _ _ fact202 fact19 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact204 : ¬(Finite (ℕ → Bool)) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact205 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic23 _ _ _ fact202 fact204 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact206 : TopologyByExample.HasNontrivialConvergentSequence (sp4) :=
  have _h360 : Nonempty (ℕ → Bool) := inferInstance
  have _h361 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic94 _ _ _ fact205 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact207 : T2Space (sp4) :=
  propLogic141 _ _ _ fact195 fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact208 : ¬(TopologyByExample.ContainsBetaNat (sp4)) :=
  propLogic17 _ _ _ fact207 fact203 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp4)))
private theorem fact209 : ¬(PerfectlyNormalSpace (sp4)) :=
  have _h368 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact10 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact210 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp4)) :=
  have _h371 : Nonempty (ℕ → Bool) := inferInstance
  have _h372 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic143 _ _ _ fact28 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact211 : ¬(CompletelyNormalSpace (sp4)) :=
  have _h375 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact9 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact212 : ¬(TopologyByExample.HereditarilySeparableSpace (sp4)) :=
  have _h378 : Nonempty (ℕ → Bool) := inferInstance
  have _h379 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic143 _ _ _ fact29 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact213 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic66 _ _ Shared03.fact153 («conditional_rule.countable-power-scattered» (X := (Bool)))
private theorem fact214 : ¬(TopologyByExample.ScatteredSpace (sp4)) :=
  have _h384 : Nonempty (ℕ → Bool) := inferInstance
  have _h385 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic87 _ _ _ fact213 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h388 : Nonempty (ℕ → Bool) := inferInstance
  have _h389 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact23 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact216 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact202 fact204 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
private theorem fact217 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic8 _ _ _ fact195 fact216 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ → Bool)))
private theorem fact218 : ¬(ExtremallyDisconnected (sp4)) :=
  have _h396 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic60 _ _ fact217 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact219 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact152 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
private theorem fact220 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic9 _ _ _ _ fact219 fact195 fact205 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
private theorem fact221 : ¬(TopologyByExample.FSpace (sp4)) :=
  have _h403 : Nonempty (ℕ → Bool) := inferInstance
  have _h404 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic144 _ _ _ fact220 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact222 : ¬(∃ o : LinearOrder (sp4), @OrderTopology (sp4) _ o.toPreorder) :=
  have _h407 : Nonempty (ℕ → Bool) := inferInstance
  have _h408 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic149 _ _ _ _ _ fact6 fact38 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact223 : ¬(TopologyByExample.DyadicSpace (sp4)) :=
  have _h411 : Nonempty (ℕ → Bool) := inferInstance
  have _h412 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact39 («conditional_rule.product-dyadic» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact224 : ¬(TopologyByExample.EberleinCompactSpace (sp4)) :=
  have _h415 : Nonempty (ℕ → Bool) := inferInstance
  have _h416 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact41 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact225 : ¬(TopologyByExample.CorsonCompactSpace (sp4)) :=
  have _h419 : Nonempty (ℕ → Bool) := inferInstance
  have _h420 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic92 _ _ _ fact40 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact226 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic73 _ _ Shared03.fact154 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact227 : ¬(PreconnectedSpace (sp4)) :=
  have _h425 : Nonempty (ℕ → Bool) := inferInstance
  have _h426 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic87 _ _ _ fact226 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact228 : CompactSpace (sp4) :=
  propLogic141 _ _ _ fact194 fact6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ConeLexicographicSquare)))
private theorem fact229 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
private theorem fact230 : ¬(SecondCountableTopology (sp5)) :=
  have _h434 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact229 («conditional_rule.product-second-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact231 : ¬(Finite (sp5)) :=
  propLogic12 _ _ fact230 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact232 : ¬(Countable (sp5)) :=
  have _h438 : Nonempty (ℕ → Bool) := inferInstance
  have _h439 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic87 _ _ _ fact181 («conditional_rule.product-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact233 : ¬(Cardinal.mk (sp5) ≤ Cardinal.continuum) :=
  have _h442 : Nonempty (ℕ → Bool) := inferInstance
  have _h443 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact83 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact234 : TopologyByExample.WeightAtMostContinuum (sp5) :=
  propLogic141 _ _ _ fact186 fact88 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact235 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h448 : Nonempty (ℕ → Bool) := inferInstance
  have _h449 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact91 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact236 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic62 _ _ Shared03.fact166 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact237 : TopologicalSpace.SeparableSpace (sp5) :=
  propLogic141 _ _ _ fact236 fact84 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact238 : ∀ S : Set (Set (sp5)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp5)))
private theorem fact239 : ¬(FirstCountableTopology (sp5)) :=
  have _h458 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact93 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact240 : ¬(TopologyByExample.RadialSpace (sp5)) :=
  have _h462 : Nonempty (ℕ → Bool) := inferInstance
  have _h463 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic143 _ _ _ fact94 («conditional_rule.product-radial-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact241 : ¬(FrechetUrysohnSpace (sp5)) :=
  propLogic12 _ _ fact240 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp5)))
private theorem fact242 : ¬(SequentialSpace (sp5)) :=
  have _h467 : Nonempty (ℕ → Bool) := inferInstance
  have _h468 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic143 _ _ _ fact97 («conditional_rule.product-sequential-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact243 : ¬(TopologyByExample.CountablyTightSpace (sp5)) :=
  have _h471 : Nonempty (ℕ → Bool) := inferInstance
  have _h472 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic143 _ _ _ fact98 («conditional_rule.product-countable-tightness-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact244 : TopologyByExample.ContainsBetaNat (sp5) :=
  have _h476 : Nonempty (ℕ → Bool) := inferInstance
  have _h477 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic161 _ _ _ fact82 («conditional_rule.product-contains-beta-nat» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact245 : T2Space (sp5) :=
  propLogic141 _ _ _ fact195 fact85 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact246 : ¬(SeqCompactSpace (sp5)) :=
  propLogic45 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp5)))
private theorem fact247 : TopologyByExample.HasNontrivialConvergentSequence (sp5) :=
  have _h483 : Nonempty (ℕ → Bool) := inferInstance
  have _h484 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic94 _ _ _ fact205 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact248 : ¬(PerfectlyNormalSpace (sp5)) :=
  have _h487 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact90 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact249 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp5)) :=
  have _h490 : Nonempty (ℕ → Bool) := inferInstance
  have _h491 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic143 _ _ _ fact101 («conditional_rule.product-hereditarily-paracompact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact250 : ¬(CompletelyNormalSpace (sp5)) :=
  have _h494 : Nonempty (ℕ → Bool) := inferInstance
  propLogic60 _ _ fact89 («conditional_rule.product-completely-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact251 : ¬(TopologyByExample.HereditarilySeparableSpace (sp5)) :=
  have _h497 : Nonempty (ℕ → Bool) := inferInstance
  have _h498 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic143 _ _ _ fact102 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact252 : ¬(TopologyByExample.ScatteredSpace (sp5)) :=
  have _h501 : Nonempty (ℕ → Bool) := inferInstance
  have _h502 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic87 _ _ _ fact213 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h505 : Nonempty (ℕ → Bool) := inferInstance
  have _h506 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact107 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact254 : ¬(ExtremallyDisconnected (sp5)) :=
  have _h509 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic60 _ _ fact217 («conditional_rule.product-extremally-disconnected-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact255 : ¬(TopologyByExample.FSpace (sp5)) :=
  have _h512 : Nonempty (ℕ → Bool) := inferInstance
  have _h513 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic144 _ _ _ fact220 («conditional_rule.product-f-space-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact256 : ¬(∃ o : LinearOrder (sp5), @OrderTopology (sp5) _ o.toPreorder) :=
  have _h516 : Nonempty (ℕ → Bool) := inferInstance
  have _h517 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic149 _ _ _ _ _ fact78 fact119 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact257 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic7 _ _ Shared03.fact159 (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
private theorem fact258 : TopologyByExample.DyadicSpace (sp5) :=
  propLogic141 _ _ _ fact257 fact99 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact259 : ¬(TopologyByExample.EberleinCompactSpace (sp5)) :=
  have _h524 : Nonempty (ℕ → Bool) := inferInstance
  have _h525 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact120 («conditional_rule.product-eberlein-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact260 : ¬(TopologyByExample.CorsonCompactSpace (sp5)) :=
  have _h528 : Nonempty (ℕ → Bool) := inferInstance
  have _h529 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic92 _ _ _ fact121 («conditional_rule.product-corson-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact261 : ¬(PreconnectedSpace (sp5)) :=
  have _h532 : Nonempty (ℕ → Bool) := inferInstance
  have _h533 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic87 _ _ _ fact226 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact262 : CompactSpace (sp5) :=
  propLogic141 _ _ _ fact194 fact78 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.ContinuumCube)))
private theorem fact263 : ¬(SecondCountableTopology (sp3)) :=
  have h540 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h540
  have h541 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h541
  have _h539 : Nonempty (Circle × Circle) := inferInstance
  propLogic60 _ _ Shared02.fact65 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact264 : ¬(Finite (sp3)) :=
  propLogic12 _ _ fact263 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp3)))
private theorem fact265 : ¬(Countable (sp3)) :=
  have _h545 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h547 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h547
  have h548 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h548
  have _h546 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared02.fact42 («conditional_rule.product-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact266 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic146 _ _ Shared01.fact72 Shared01.fact72 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
private theorem fact267 : Cardinal.mk (sp3) ≤ Cardinal.continuum :=
  propLogic141 _ _ _ Shared02.fact33 fact266 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)) (h1 := h1) (h2 := h2))
private theorem fact268 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact110 Shared01.fact110 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact269 : TopologyByExample.WeightAtMostContinuum (sp3) :=
  propLogic141 _ _ _ Shared02.fact69 fact268 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact270 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h559 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h561 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h561
  have h562 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h562
  have _h560 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared02.fact61 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact271 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have h566 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h566
  have h567 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h567
  have _h565 : Nonempty (Circle × Circle) := inferInstance
  propLogic60 _ _ Shared02.fact57 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact272 : ¬(∀ S : Set (Set (sp3)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have h571 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h571
  have h572 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h572
  have _h570 : Nonempty (Circle × Circle) := inferInstance
  propLogic60 _ _ Shared02.fact43 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact273 : FirstCountableTopology (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact71 Shared01.fact71 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact274 : FirstCountableTopology (sp3) :=
  propLogic141 _ _ _ Shared02.fact44 fact273 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact275 : FrechetUrysohnSpace (sp3) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp3)))
private theorem fact276 : SequentialSpace (Circle × Circle) :=
  propLogic162 _ _ _ _ _ Shared01.fact68 Shared01.fact70 Shared01.fact71 Shared01.fact106 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact277 : SequentialSpace (sp3) :=
  propLogic159 _ _ _ _ _ _ _ _ _ Shared02.fact34 Shared02.fact35 Shared02.fact44 fact276 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact278 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic163 _ _ _ _ Shared01.fact68 Shared01.fact70 Shared01.fact92 Shared01.fact92 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
private theorem fact279 : TopologyByExample.CountablyTightSpace (sp3) :=
  propLogic160 _ _ _ _ _ _ _ Shared02.fact34 Shared02.fact35 Shared02.fact47 fact278 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact280 : TopologyByExample.RadialSpace (sp3) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp3)))
private theorem fact281 : SeqCompactSpace (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact107 Shared01.fact107 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact282 : SeqCompactSpace (sp3) :=
  propLogic141 _ _ _ Shared02.fact66 fact281 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact283 : TopologyByExample.HasNontrivialConvergentSequence (sp3) :=
  have _h595 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h597 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h597
  have h598 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h598
  have _h596 : Nonempty (Circle × Circle) := inferInstance
  propLogic94 _ _ _ Shared02.fact54 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact284 : T2Space (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact70 Shared01.fact70 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact285 : T2Space (sp3) :=
  propLogic141 _ _ _ Shared02.fact35 fact284 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact286 : ¬(TopologyByExample.ContainsBetaNat (sp3)) :=
  propLogic17 _ _ _ fact285 fact282 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp3)))
private theorem fact287 : ¬(PerfectlyNormalSpace (sp3)) :=
  have h608 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h608
  have h609 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h609
  have _h607 : Nonempty (Circle × Circle) := inferInstance
  propLogic60 _ _ Shared02.fact62 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact288 : T1Space (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact108 Shared01.fact108 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact289 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h616 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic74 _ _ Shared01.fact93 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
private theorem fact290 : ¬(CompletelyNormalSpace (sp3)) :=
  propLogic164 _ _ _ _ _ _ _ _ _ Shared02.fact62 fact288 fact273 fact289 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact291 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp3)) :=
  propLogic4 _ _ _ fact285 fact290 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (sp3)))
private theorem fact292 : ¬(TopologyByExample.HereditarilySeparableSpace (sp3)) :=
  have _h621 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h623 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h623
  have h624 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h624
  have _h622 : Nonempty (Circle × Circle) := inferInstance
  propLogic144 _ _ _ Shared02.fact58 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact293 : ¬(TopologyByExample.ScatteredSpace (sp3)) :=
  have _h627 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h629 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h629
  have h630 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h630
  have _h628 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared02.fact64 («conditional_rule.product-scattered» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h633 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h635 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h635
  have h636 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h636
  have _h634 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared02.fact70 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact295 : ¬(ExtremallyDisconnected (sp3)) :=
  have h640 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h640
  have h641 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h641
  have _h639 : Nonempty (Circle × Circle) := inferInstance
  propLogic60 _ _ Shared02.fact52 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact296 : ¬(TopologyByExample.FSpace (sp3)) :=
  have _h644 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h646 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h646
  have h647 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h647
  have _h645 : Nonempty (Circle × Circle) := inferInstance
  propLogic144 _ _ _ Shared02.fact55 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact297 : ¬(∃ o : LinearOrder (sp3), @OrderTopology (sp3) _ o.toPreorder) :=
  have _h650 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h652 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h652
  have h653 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h653
  have _h651 : Nonempty (Circle × Circle) := inferInstance
  propLogic165 _ _ _ _ _ Shared02.fact34 Shared02.fact41 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact298 : ¬(TopologyByExample.DyadicSpace (sp3)) :=
  have _h656 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h658 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h658
  have h659 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h659
  have _h657 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared02.fact49 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact299 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact81 Shared01.fact81 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact300 : TopologyByExample.EberleinCompactSpace (sp3) :=
  propLogic141 _ _ _ Shared02.fact39 fact299 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact301 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact82 Shared01.fact82 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact302 : TopologyByExample.CorsonCompactSpace (sp3) :=
  propLogic141 _ _ _ Shared02.fact40 fact301 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact303 : ¬(PreconnectedSpace (sp3)) :=
  have _h670 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  have h672 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h672
  have h673 : Nonempty Circle := TopologyByExample.Circle.nonempty
  let : Nonempty Circle := h673
  have _h671 : Nonempty (Circle × Circle) := inferInstance
  propLogic87 _ _ _ Shared02.fact38 («conditional_rule.product-connected» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact304 : CompactSpace (Circle × Circle) :=
  propLogic146 _ _ Shared01.fact68 Shared01.fact68 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
private theorem fact305 : CompactSpace (sp3) :=
  propLogic141 _ _ _ Shared02.fact34 fact304 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConcentricCircles)) (Y := (Circle × Circle)))
private theorem fact306 : ¬(SecondCountableTopology (sp0)) :=
  have _h681 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic60 _ _ fact1 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact307 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact306 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp0)))
private theorem fact308 : ¬(Countable (sp0)) :=
  have _h685 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h686 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact3 («conditional_rule.product-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact309 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic62 _ _ Shared00.fact74 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact310 : Cardinal.mk (sp0) ≤ Cardinal.continuum :=
  propLogic33 _ _ _ fact5 fact309 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) (h1 := h1) (h2 := h2))
private theorem fact311 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic62 _ _ Shared00.fact106 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact312 : TopologyByExample.WeightAtMostContinuum (sp0) :=
  propLogic33 _ _ _ fact8 fact311 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact313 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h697 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h698 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact11 («conditional_rule.product-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact314 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  have _h701 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic60 _ _ fact0 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact315 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h704 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic60 _ _ fact12 («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact316 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic73 _ _ Shared00.fact96 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact317 : ¬(FirstCountableTopology (sp0)) :=
  have _h709 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  propLogic60 _ _ fact316 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact318 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic74 _ _ Shared00.fact104 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact319 : ¬(TopologyByExample.RadialSpace (sp0)) :=
  have _h715 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h716 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic70 _ _ _ fact318 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact320 : ¬(FrechetUrysohnSpace (sp0)) :=
  propLogic12 _ _ fact319 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp0)))
private theorem fact321 : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic62 _ _ Shared00.fact90 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact322 : SequentialSpace (sp0) :=
  propLogic63 _ _ _ _ _ _ _ _ _ fact6 fact7 fact13 fact321 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact323 : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic152 _ _ _ _ Shared00.fact75 Shared00.fact78 Shared00.fact91 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact324 : TopologyByExample.CountablyTightSpace (sp0) :=
  propLogic64 _ _ _ _ _ _ _ fact6 fact7 fact16 fact323 («conditional_rule.product-countable-tightness-compact-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact325 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic62 _ _ Shared00.fact97 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact326 : SeqCompactSpace (sp0) :=
  propLogic33 _ _ _ fact19 fact325 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact327 : TopologyByExample.HasNontrivialConvergentSequence (sp0) :=
  have _h732 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h733 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic65 _ _ _ fact26 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact328 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic7 _ _ Shared00.fact78 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact329 : T2Space (sp0) :=
  propLogic33 _ _ _ fact7 fact328 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact330 : ¬(TopologyByExample.ContainsBetaNat (sp0)) :=
  propLogic17 _ _ _ fact329 fact326 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp0)))
private theorem fact331 : ¬(PerfectlyNormalSpace (sp0)) :=
  have _h742 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic60 _ _ fact10 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact332 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp0)) :=
  have _h745 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h746 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic68 _ _ _ fact28 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact333 : ¬(CompletelyNormalSpace (sp0)) :=
  have _h749 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic60 _ _ fact9 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact334 : ¬(TopologyByExample.HereditarilySeparableSpace (sp0)) :=
  have _h752 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h753 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic68 _ _ _ fact29 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact335 : ¬(TopologyByExample.ScatteredSpace (sp0)) :=
  have _h756 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h757 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact31 («conditional_rule.product-scattered» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h760 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h761 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact23 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact337 : ¬(ExtremallyDisconnected (sp0)) :=
  have _h764 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic60 _ _ fact36 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact338 : ¬(TopologyByExample.FSpace (sp0)) :=
  have _h767 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h768 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic68 _ _ _ fact37 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact339 : ¬(∃ o : LinearOrder (sp0), @OrderTopology (sp0) _ o.toPreorder) :=
  have _h771 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h772 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic69 _ _ _ _ _ fact6 fact38 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact340 : ¬(TopologyByExample.DyadicSpace (sp0)) :=
  have _h775 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h776 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact39 («conditional_rule.product-dyadic» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact341 : ¬(TopologyByExample.EberleinCompactSpace (sp0)) :=
  have _h779 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h780 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact41 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact342 : ¬(TopologyByExample.CorsonCompactSpace (sp0)) :=
  have _h783 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  have _h784 : Nonempty (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) := inferInstance
  propLogic61 _ _ _ fact40 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact343 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic89 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact344 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact345 : PreconnectedSpace (sp0) :=
  propLogic33 _ _ _ fact34 fact344 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact346 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  have _h794 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  propLogic7 _ _ Shared00.fact75 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
private theorem fact347 : CompactSpace (sp0) :=
  propLogic33 _ _ _ fact6 fact346 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
private theorem fact348 : ¬(SecondCountableTopology (sp1)) :=
  have _h799 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ fact229 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact349 : ¬(Finite (sp1)) :=
  propLogic12 _ _ fact348 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp1)))
private theorem fact350 : ¬(Countable (sp1)) :=
  have _h803 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h804 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact80 («conditional_rule.product-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact351 : ¬(Cardinal.mk (sp1) ≤ Cardinal.continuum) :=
  have _h807 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h808 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact83 («conditional_rule.product-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact352 : TopologyByExample.WeightAtMostContinuum (sp1) :=
  propLogic33 _ _ _ fact88 Shared00.fact169 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact353 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h813 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h814 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact91 («conditional_rule.product-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact354 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic33 _ _ _ fact84 Shared00.fact133 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact355 : ∀ S : Set (Set (sp1)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact354 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp1)))
private theorem fact356 : ¬(FirstCountableTopology (sp1)) :=
  have _h821 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ fact93 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact357 : ¬(TopologyByExample.RadialSpace (sp1)) :=
  have _h825 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h826 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic68 _ _ _ fact94 («conditional_rule.product-radial-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact358 : ¬(FrechetUrysohnSpace (sp1)) :=
  propLogic12 _ _ fact357 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (sp1)))
private theorem fact359 : ¬(SequentialSpace (sp1)) :=
  have _h830 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h831 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic68 _ _ _ fact97 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact360 : ¬(TopologyByExample.CountablyTightSpace (sp1)) :=
  have _h834 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h835 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic68 _ _ _ fact98 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact361 : TopologyByExample.ContainsBetaNat (sp1) :=
  have _h839 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h840 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic119 _ _ _ fact82 («conditional_rule.product-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact362 : T2Space (sp1) :=
  propLogic33 _ _ _ fact85 Shared00.fact148 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact363 : ¬(SeqCompactSpace (sp1)) :=
  propLogic45 _ _ _ fact361 fact362 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (sp1)))
private theorem fact364 : TopologyByExample.HasNontrivialConvergentSequence (sp1) :=
  have _h846 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h847 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic65 _ _ _ fact100 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact365 : ¬(PerfectlyNormalSpace (sp1)) :=
  have _h850 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ fact90 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact366 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) :=
  have _h853 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h854 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic68 _ _ _ fact101 («conditional_rule.product-hereditarily-paracompact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact367 : ¬(CompletelyNormalSpace (sp1)) :=
  have _h857 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ fact89 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact368 : ¬(TopologyByExample.HereditarilySeparableSpace (sp1)) :=
  have _h860 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h861 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic68 _ _ _ fact102 («conditional_rule.product-hereditarily-separable-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact369 : ¬(TopologyByExample.ScatteredSpace (sp1)) :=
  have _h864 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h865 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact103 («conditional_rule.product-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact370 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h868 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h869 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact107 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact371 : ¬(ExtremallyDisconnected (sp1)) :=
  have _h872 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic60 _ _ fact115 («conditional_rule.product-extremally-disconnected-first-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact372 : ¬(TopologyByExample.FSpace (sp1)) :=
  have _h875 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h876 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic68 _ _ _ fact118 («conditional_rule.product-f-space-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact373 : ¬(∃ o : LinearOrder (sp1), @OrderTopology (sp1) _ o.toPreorder) :=
  have _h879 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h880 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic69 _ _ _ _ _ fact78 fact119 («conditional_rule.product-linearly-orderable-compact-factors» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact374 : ¬(TopologyByExample.DyadicSpace (sp1)) :=
  have _h883 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h884 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic71 _ _ _ Shared00.fact146 («conditional_rule.product-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact375 : ¬(TopologyByExample.EberleinCompactSpace (sp1)) :=
  have _h887 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h888 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact120 («conditional_rule.product-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact376 : ¬(TopologyByExample.CorsonCompactSpace (sp1)) :=
  have _h891 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h892 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic61 _ _ _ fact121 («conditional_rule.product-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact377 : PreconnectedSpace (sp1) :=
  propLogic33 _ _ _ fact110 Shared00.fact131 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact378 : CompactSpace (sp1) :=
  propLogic33 _ _ _ fact78 Shared00.fact128 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact379 : ¬(Finite (sp2)) :=
  propLogic61 _ _ _ fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact380 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
private theorem fact381 : T1Space (sp2) :=
  propLogic76 _ _ _ fact380 Shared00.fact157 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact382 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
private theorem fact383 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic22 _ _ _ fact105 fact382 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
private theorem fact384 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp2)) :=
  propLogic61 _ _ _ fact383 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact385 : ¬(Countable (sp2)) :=
  propLogic32 _ _ _ fact381 fact384 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp2)))
private theorem fact386 : ¬(Cardinal.mk (sp2) ≤ Cardinal.continuum) :=
  propLogic61 _ _ _ fact83 («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact387 : TopologyByExample.WeightAtMostContinuum (sp2) :=
  propLogic76 _ _ _ fact88 Shared00.fact169 («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact388 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic61 _ _ _ fact91 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact389 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic76 _ _ _ fact84 Shared00.fact133 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact390 : ∀ S : Set (Set (sp2)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic76 _ _ _ fact92 Shared00.fact139 («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact391 : ¬(FirstCountableTopology (sp2)) :=
  propLogic61 _ _ _ fact93 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact392 : ¬(FrechetUrysohnSpace (sp2)) :=
  propLogic61 _ _ _ fact95 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact393 : ¬(SequentialSpace (sp2)) :=
  propLogic61 _ _ _ fact97 («conditional_rule.sum-sequential» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact394 : ¬(TopologyByExample.CountablyTightSpace (sp2)) :=
  propLogic61 _ _ _ fact98 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact395 : ¬(TopologyByExample.RadialSpace (sp2)) :=
  propLogic61 _ _ _ fact94 («conditional_rule.sum-radial» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact396 : ¬(SeqCompactSpace (sp2)) :=
  propLogic61 _ _ _ fact79 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact397 : TopologyByExample.HasNontrivialConvergentSequence (sp2) :=
  propLogic65 _ _ _ fact100 («conditional_rule.sum-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact398 : TopologyByExample.ContainsBetaNat (sp2) :=
  propLogic65 _ _ _ fact82 («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact399 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic61 _ _ _ fact90 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact400 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp2)) :=
  propLogic61 _ _ _ fact101 («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact401 : ¬(CompletelyNormalSpace (sp2)) :=
  propLogic61 _ _ _ fact89 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact402 : ¬(TopologyByExample.HereditarilySeparableSpace (sp2)) :=
  propLogic61 _ _ _ fact102 («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact403 : ¬(TopologyByExample.ScatteredSpace (sp2)) :=
  propLogic61 _ _ _ fact103 («conditional_rule.sum-scattered» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic61 _ _ _ fact107 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact405 : ¬(ExtremallyDisconnected (sp2)) :=
  propLogic61 _ _ _ fact115 («conditional_rule.sum-extremally-disconnected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact406 : ¬(TopologyByExample.FSpace (sp2)) :=
  propLogic61 _ _ _ fact118 («conditional_rule.sum-f-space» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact407 : ¬(∃ o : LinearOrder (sp2), @OrderTopology (sp2) _ o.toPreorder) :=
  propLogic84 _ _ _ _ _ fact78 Shared00.fact128 fact119 («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact408 : ¬(TopologyByExample.DyadicSpace (sp2)) :=
  propLogic71 _ _ _ Shared00.fact146 («conditional_rule.sum-dyadic» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact409 : ¬(TopologyByExample.EberleinCompactSpace (sp2)) :=
  propLogic61 _ _ _ fact120 («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact410 : ¬(TopologyByExample.CorsonCompactSpace (sp2)) :=
  propLogic61 _ _ _ fact121 («conditional_rule.sum-corson-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact411 : ¬(PreconnectedSpace (sp2)) :=
  have _h963 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  have _h964 : Nonempty TopologyByExample.Helly.Space := inferInstance
  propLogic99 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact412 : CompactSpace (sp2) :=
  propLogic76 _ _ _ fact78 Shared00.fact128 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
private theorem fact413 : T2Space (sp2) :=
  propLogic76 _ _ _ fact85 Shared00.fact148 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.Helly.Space)))
-- 0011000111111100000000000001: cone-lexicographic-square
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(Finite TopologyByExample.ConeLexicographicSquare)) ∧ (¬(Countable TopologyByExample.ConeLexicographicSquare)) ∧ (Cardinal.mk TopologyByExample.ConeLexicographicSquare ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConeLexicographicSquare) ∧ (FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare) ∧ (SequentialSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConeLexicographicSquare) ∧ (SeqCompactSpace TopologyByExample.ConeLexicographicSquare) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConeLexicographicSquare) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConeLexicographicSquare)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConeLexicographicSquare, @OrderTopology TopologyByExample.ConeLexicographicSquare _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConeLexicographicSquare)) ∧ (PreconnectedSpace TopologyByExample.ConeLexicographicSquare) := ⟨fact2, fact3, fact5, fact8, fact11, fact0, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact26, fact27, fact10, fact28, fact9, fact29, fact31, fact23, fact36, fact37, fact38, fact39, fact41, fact40, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.ConeLexicographicSquare) = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  Core.mk_realises 134233996 (dec_false fact2) (dec_false fact3) (dec_true fact5) (dec_true fact8) (dec_false fact11) (dec_false fact0) (dec_false fact12) (dec_true fact13) (dec_true fact14) (dec_true fact15) (dec_true fact16) (dec_true fact17) (dec_true fact19) (dec_true fact26) (dec_false fact27) (dec_false fact10) (dec_false fact28) (dec_false fact9) (dec_false fact29) (dec_false fact31) (dec_false fact23) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact41) (dec_false fact40) (dec_true fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134233996 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConeLexicographicSquare), inferInstance, ⟨fact6, fact7⟩, realises16⟩
-- 0011000111111100110000000111: connected-eberlein-comb
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness17 : (¬(Finite TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(Countable TopologyByExample.ConnectedEberleinComb.Space)) ∧ (Cardinal.mk TopologyByExample.ConnectedEberleinComb.Space ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedEberleinComb.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology TopologyByExample.ConnectedEberleinComb.Space) ∧ (FrechetUrysohnSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SequentialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ConnectedEberleinComb.Space, @OrderTopology TopologyByExample.ConnectedEberleinComb.Space _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedEberleinComb.Space)) ∧ (TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedEberleinComb.Space) ∧ (PreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space) := ⟨fact46, fact45, fact48, fact49, fact52, fact53, fact50, fact47, fact54, fact55, fact56, fact57, fact59, fact60, fact63, fact67, fact61, fact62, fact68, fact69, fact73, fact74, fact75, fact44, fact51, fact76, fact77, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises17 : Core.studyRow (TopologyByExample.ConnectedEberleinComb.Space) = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  Core.mk_realises 235093900 (dec_false fact46) (dec_false fact45) (dec_true fact48) (dec_true fact49) (dec_false fact52) (dec_false fact53) (dec_false fact50) (dec_true fact47) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_true fact59) (dec_true fact60) (dec_false fact63) (dec_false fact67) (dec_true fact61) (dec_true fact62) (dec_false fact68) (dec_false fact69) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact44) (dec_false fact51) (dec_true fact76) (dec_true fact77) (dec_true fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow17 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (235093900 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedEberleinComb.Space), inferInstance, ⟨fact42, fact43⟩, realises17⟩
-- 0001000000011100010000010001: connected-lexicographic-cube-kappa
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) ∧ (¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)) ∧ (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := ⟨Shared00.fact23, Shared00.fact12, Shared00.fact0, Shared00.fact10, Shared00.fact33, Shared00.fact30, Shared00.fact14, Shared00.fact13, Shared00.fact25, Shared00.fact24, Shared00.fact15, Shared00.fact29, Shared00.fact36, Shared00.fact19, Shared00.fact9, Shared00.fact34, Shared00.fact28, Shared00.fact4, Shared00.fact31, Shared00.fact35, Shared00.fact37, Shared00.fact21, Shared00.fact22, Shared00.fact3, Shared00.fact17, Shared00.fact18, Shared00.fact11, Shared00.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow (TopologyByExample.ConnectedLexicographicCubeKappa.Space) = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  Core.mk_realises 142751752 (dec_false Shared00.fact23) (dec_false Shared00.fact12) (dec_false Shared00.fact0) (dec_true Shared00.fact10) (dec_false Shared00.fact33) (dec_false Shared00.fact30) (dec_false Shared00.fact14) (dec_false Shared00.fact13) (dec_false Shared00.fact25) (dec_false Shared00.fact24) (dec_false Shared00.fact15) (dec_true Shared00.fact29) (dec_true Shared00.fact36) (dec_true Shared00.fact19) (dec_false Shared00.fact9) (dec_false Shared00.fact34) (dec_false Shared00.fact28) (dec_true Shared00.fact4) (dec_false Shared00.fact31) (dec_false Shared00.fact35) (dec_false Shared00.fact37) (dec_false Shared00.fact21) (dec_false Shared00.fact22) (dec_true Shared00.fact3) (dec_false Shared00.fact17) (dec_false Shared00.fact18) (dec_false Shared00.fact11) (dec_true Shared00.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (142751752 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ConnectedLexicographicCubeKappa.Space), inferInstance, ⟨Shared00.fact2, Shared00.fact5⟩, realises18⟩
-- 0001011000000110000000001001: continuum-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(Finite TopologyByExample.ContinuumCube)) ∧ (¬(Countable TopologyByExample.ContinuumCube)) ∧ (¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube) ∧ (∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology TopologyByExample.ContinuumCube)) ∧ (¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube)) ∧ (¬(SequentialSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube)) ∧ (¬(SeqCompactSpace TopologyByExample.ContinuumCube)) ∧ (TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube) ∧ (TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube) ∧ (¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(CompletelyNormalSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube)) ∧ (¬(ExtremallyDisconnected TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube)) ∧ (¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube) ∧ (¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube)) ∧ (¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube)) ∧ (PreconnectedSpace TopologyByExample.ContinuumCube) := ⟨fact81, fact80, fact83, fact88, fact91, fact84, fact92, fact93, fact95, fact97, fact98, fact94, fact79, fact100, fact82, fact90, fact101, fact89, fact102, fact103, fact107, fact115, fact118, fact119, fact99, fact120, fact121, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.ContinuumCube) = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  Core.mk_realises 151019624 (dec_false fact81) (dec_false fact80) (dec_false fact83) (dec_true fact88) (dec_false fact91) (dec_true fact84) (dec_true fact92) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact94) (dec_false fact79) (dec_true fact100) (dec_true fact82) (dec_false fact90) (dec_false fact101) (dec_false fact89) (dec_false fact102) (dec_false fact103) (dec_false fact107) (dec_false fact115) (dec_false fact118) (dec_false fact119) (dec_true fact99) (dec_false fact120) (dec_false fact121) (dec_true fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (151019624 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ContinuumCube), inferInstance, ⟨fact78, fact85⟩, realises19⟩
-- 0111111111111101111110011110: one-point-compactification(discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(Finite (OnePoint (ℕ)))) ∧ (Countable (OnePoint (ℕ))) ∧ (Cardinal.mk (OnePoint (ℕ)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum (OnePoint (ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint (ℕ))) ∧ (TopologicalSpace.SeparableSpace (OnePoint (ℕ))) ∧ (∀ S : Set (Set (OnePoint (ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (FirstCountableTopology (OnePoint (ℕ))) ∧ (FrechetUrysohnSpace (OnePoint (ℕ))) ∧ (SequentialSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CountablyTightSpace (OnePoint (ℕ))) ∧ (TopologyByExample.RadialSpace (OnePoint (ℕ))) ∧ (SeqCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HasNontrivialConvergentSequence (OnePoint (ℕ))) ∧ (¬(TopologyByExample.ContainsBetaNat (OnePoint (ℕ)))) ∧ (PerfectlyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilyParacompactSpace (OnePoint (ℕ))) ∧ (CompletelyNormalSpace (OnePoint (ℕ))) ∧ (TopologyByExample.HereditarilySeparableSpace (OnePoint (ℕ))) ∧ (TopologyByExample.ScatteredSpace (OnePoint (ℕ))) ∧ (ZeroDimensionalSpace (OnePoint (ℕ))) ∧ (¬(ExtremallyDisconnected (OnePoint (ℕ)))) ∧ (¬(TopologyByExample.FSpace (OnePoint (ℕ)))) ∧ (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) ∧ (TopologyByExample.DyadicSpace (OnePoint (ℕ))) ∧ (TopologyByExample.EberleinCompactSpace (OnePoint (ℕ))) ∧ (TopologyByExample.CorsonCompactSpace (OnePoint (ℕ))) ∧ (¬(PreconnectedSpace (OnePoint (ℕ)))) := ⟨fact131, fact133, fact136, fact141, fact151, fact152, fact150, fact154, fact155, fact156, fact159, fact160, fact162, fact164, fact168, fact170, fact145, fact167, fact158, fact147, fact172, fact173, fact174, fact153, fact175, fact148, fact176, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (OnePoint (ℕ)) = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  Core.mk_realises 127909886 (dec_false fact131) (dec_true fact133) (dec_true fact136) (dec_true fact141) (dec_true fact151) (dec_true fact152) (dec_true fact150) (dec_true fact154) (dec_true fact155) (dec_true fact156) (dec_true fact159) (dec_true fact160) (dec_true fact162) (dec_true fact164) (dec_false fact168) (dec_true fact170) (dec_true fact145) (dec_true fact167) (dec_true fact158) (dec_true fact147) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_true fact153) (dec_true fact175) (dec_true fact148) (dec_true fact176) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (127909886 : Nat).testBit i.val) :=
  ⟨(OnePoint (ℕ)), inferInstance, ⟨fact142, fact143⟩, realises35⟩
-- 0011000111111100000000000000: product(cantor-set, cone-lexicographic-square)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SequentialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare))) ∧ (¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)))) := ⟨fact180, fact182, fact185, fact187, fact188, fact189, fact190, fact192, fact193, fact196, fact200, fact201, fact203, fact206, fact208, fact209, fact210, fact211, fact212, fact214, fact215, fact218, fact221, fact222, fact223, fact224, fact225, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)) = (fun i ↦ (16268 : Nat).testBit i.val) :=
  Core.mk_realises 16268 (dec_false fact180) (dec_false fact182) (dec_true fact185) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact192) (dec_true fact193) (dec_true fact196) (dec_true fact200) (dec_true fact201) (dec_true fact203) (dec_true fact206) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact218) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16268 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ConeLexicographicSquare)), inferInstance, ⟨fact228, fact207⟩, realises47⟩
-- 0001011000000110000000001000: product(cantor-set, continuum-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(Finite ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Countable ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.ContinuumCube))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SequentialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(ExtremallyDisconnected ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.FSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.ContinuumCube)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) _ o.toPreorder)) ∧ (TopologyByExample.DyadicSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (TopologyByExample.ContinuumCube)))) := ⟨fact231, fact232, fact233, fact234, fact235, fact237, fact238, fact239, fact241, fact242, fact243, fact240, fact246, fact247, fact244, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact258, fact259, fact260, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((ℕ → Bool) × (TopologyByExample.ContinuumCube)) = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  Core.mk_realises 16801896 (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_true fact237) (dec_true fact238) (dec_false fact239) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact240) (dec_false fact246) (dec_true fact247) (dec_true fact244) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16801896 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (TopologyByExample.ContinuumCube)), inferInstance, ⟨fact262, fact245⟩, realises48⟩
-- 0011000111111100000000000110: product(concentric-circles, torus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness60 : (¬(Finite ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(Countable ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (Cardinal.mk ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConcentricCircles) × (Circle × Circle))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (FirstCountableTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (FrechetUrysohnSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SequentialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.RadialSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (SeqCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConcentricCircles) × (Circle × Circle)), @OrderTopology ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) ∧ (TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ConcentricCircles) × (Circle × Circle)))) := ⟨fact264, fact265, fact267, fact269, fact270, fact271, fact272, fact274, fact275, fact277, fact279, fact280, fact282, fact283, fact286, fact287, fact291, fact290, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact300, fact302, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises60 : Core.studyRow ((TopologyByExample.ConcentricCircles) × (Circle × Circle)) = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  Core.mk_realises 100679564 (dec_false fact264) (dec_false fact265) (dec_true fact267) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact274) (dec_true fact275) (dec_true fact277) (dec_true fact279) (dec_true fact280) (dec_true fact282) (dec_true fact283) (dec_false fact286) (dec_false fact287) (dec_false fact291) (dec_false fact290) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact300) (dec_true fact302) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow60 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (100679564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConcentricCircles) × (Circle × Circle)), inferInstance, ⟨fact305, fact285⟩, realises60⟩
-- 0011000001101100000000000001: product(cone-lexicographic-square, uniform-cone(franklin-compact))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(Finite ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(Countable ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (Cardinal.mk ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) ≤ Cardinal.continuum) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∀ S : Set (Set ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ (¬(FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SequentialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) ∧ (¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), @OrderTopology ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))) ∧ (PreconnectedSpace ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)))) := ⟨fact307, fact308, fact310, fact312, fact313, fact314, fact315, fact317, fact320, fact322, fact324, fact319, fact326, fact327, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  Core.mk_realises 134231564 (dec_false fact307) (dec_false fact308) (dec_true fact310) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact320) (dec_true fact322) (dec_true fact324) (dec_false fact319) (dec_true fact326) (dec_true fact327) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134231564 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ConeLexicographicSquare) × (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))), inferInstance, ⟨fact347, fact329⟩, realises61⟩
-- 0001011000000110000000000001: product(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(Finite ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)))) ∧ (PreconnectedSpace ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space))) := ⟨fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact358, fact359, fact360, fact357, fact363, fact364, fact361, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)) = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  Core.mk_realises 134242408 (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact357) (dec_false fact363) (dec_true fact364) (dec_true fact361) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134242408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) × (TopologyByExample.Helly.Space)), inferInstance, ⟨fact378, fact362⟩, realises62⟩
-- 0001011000000110000000000000: sum(continuum-cube, helly-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(Finite ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Countable ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(Cardinal.mk ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) ≤ Cardinal.continuum)) ∧ (TopologyByExample.WeightAtMostContinuum ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (∀ S : Set (Set ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SequentialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.RadialSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (TopologyByExample.HasNontrivialConvergentSequence ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (TopologyByExample.ContainsBetaNat ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.ScatteredSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(ExtremallyDisconnected ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.FSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(∃ o : LinearOrder ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), @OrderTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) _ o.toPreorder)) ∧ (¬(TopologyByExample.DyadicSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)))) := ⟨fact379, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)) = (fun i ↦ (24680 : Nat).testBit i.val) :=
  Core.mk_realises 24680 (dec_false fact379) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_true fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (24680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.Helly.Space)), inferInstance, ⟨fact412, fact413⟩, realises112⟩
end TopologyByExample.Slices.CompactHausdorff.Witnesses
