/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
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
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoordinateCardinalities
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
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
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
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
public import TopologyByExample.Theorems.SmallClasses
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
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
theorem fact1 : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic40 _ _ fact0 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact2 : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
theorem fact3 : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic40 _ _ fact0 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact4 : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
theorem fact5 : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
theorem fact6 : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact7 : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic84 _ _ _ _ _ fact2 fact4 fact6 fact1 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h4 := h4))
theorem fact8 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact9 : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic85 _ _ _ fact0 fact4 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact10 : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ _ fact2 fact9 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact11 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic64 _ _ fact0 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact12 : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
theorem fact13 : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact14 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
theorem fact15 : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic43 _ _ _ fact13 fact14 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact16 : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact17 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact18 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5 _ _ _ fact6 fact17 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact19 : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact20 : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact21 : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic44 _ _ _ _ fact2 fact20 fact1 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact22 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic8 _ _ _ fact4 fact3 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact23 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact24 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h38 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h37 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) fact3 h38
  exact h37
theorem fact25 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic65 _ _ _ _ fact2 fact4 fact9 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic9 _ _ _ fact2 fact9 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact27 : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact28 : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
theorem fact29 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
theorem fact30 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact29 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
theorem fact31 : Finite Bool :=
  have h50 : Finite Bool := inferInstance
  let : Finite Bool := h50
  (by
    let X := Bool
    let h_finite := h50
    exact (inferInstance))
theorem fact32 : CompactSpace Bool :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact33 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ fact32 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact34 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact35 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h54 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h53 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact34 h54
    exact h53
theorem fact36 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact37 : ¬(Subsingleton Bool) :=
  have h59 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h59
  (by
    let X := Bool
    let h_nontrivial := h59
    exact (not_subsingleton X))
theorem fact38 : ¬(PreconnectedSpace Bool) :=
  propLogic56 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact39 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic66 _ _ fact38 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact40 : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogic21 _ _ fact35 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
theorem fact41 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact42 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic20 _ _ _ fact32 fact41 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact43 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact44 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact45 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact46 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact47 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact48 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact49 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic51 _ _ fact48 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact50 : ∀ S : Set (Set (ℕ → Bool)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ → Bool)))
theorem fact51 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ fact47 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact52 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact53 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact52 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact54 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic52 _ _ fact37 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact55 : TopologyByExample.DyadicSpace Bool :=
  propLogic20 _ _ _ fact32 fact41 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)))
theorem fact56 : TopologyByExample.DyadicSpace (ℕ → Bool) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.countable-power-dyadic» (X := (Bool)))
theorem fact57 : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
theorem fact58 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact59 : ¬(PreirreducibleSpace Bool) :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact60 : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogic52 _ _ fact59 («conditional_rule.countable-power-extremally-disconnected» (X := (Bool)))
theorem fact61 : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogic15 _ _ fact58 («conditional_rule.countable-power-f-space» (X := (Bool)))
theorem fact62 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact63 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact64 : FirstCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ fact63 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact65 : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
theorem fact66 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact67 : SeqCompactSpace Bool :=
  propLogic45 _ _ _ fact32 fact66 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact68 : SeqCompactSpace (ℕ → Bool) :=
  propLogic51 _ _ fact67 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact69 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogic7 _ _ _ fact68 fact62 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
theorem fact70 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic51 _ _ fact41 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact71 : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact72 : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h123 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h122 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic1 (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact34 h123
    exact h122
theorem fact73 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic52 _ _ fact37 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact74 : SequentialSpace (ℕ → Bool) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
theorem fact75 : T2Space Bool :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact76 : T1Space Bool :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact77 : T1Space (ℕ → Bool) :=
  propLogic51 _ _ fact76 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact78 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ fact75 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact79 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact80 : TotallyDisconnectedSpace Bool :=
  propLogic75 _ _ _ _ fact32 fact46 fact79 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact81 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ fact80 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact82 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact83 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
theorem fact84 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact85 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic51 _ _ fact84 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact86 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact87 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact88 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h152 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h151 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact87 h152
    exact h151
theorem fact89 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact90 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogic38 _ _ _ _ fact86 fact88 fact89 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact91 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h155 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h154 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact87 h155
    exact h154
theorem fact92 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic21 _ _ fact91 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact93 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact94 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact95 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h161 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h158 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic31 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact87 fact94 h161
  exact h158
theorem fact96 : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact97 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h166 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h165 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic86 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact86 fact87 fact93 h166
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact98 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h167 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h164 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic23 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact87 fact97 h167
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact99 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h169 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h168 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic23 (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact87 fact97 h169
  exact h168
theorem fact100 : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact101 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic5 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact102 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact103 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact104 : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic45 _ _ _ fact86 fact103 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact105 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact106 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic16 _ _ _ fact104 fact105 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact107 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic24 _ _ _ fact88 fact106 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact108 : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic6 _ _ _ _ _ fact86 fact88 fact105 fact92 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
theorem fact109 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact110 : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic4 _ _ fact109 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact111 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic7 _ _ _ fact104 fact105 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
theorem fact112 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact113 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic11 _ _ _ fact100 fact97 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact114 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h197 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h196 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic1 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact87 h197
    exact h196
theorem fact115 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact116 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact117 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact118 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact119 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact120 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact121 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic38 _ _ _ _ fact118 fact119 fact120 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact122 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact123 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic34 _ _ _ fact122 fact119 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact124 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact125 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact126 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic75 _ _ _ _ fact124 fact119 fact125 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact127 : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact128 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact129 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact130 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic24 _ _ _ fact126 fact129 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact131 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact132 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact133 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ fact125 fact132 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact134 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact118 fact133 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact135 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ _ fact116 fact134 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact136 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact137 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact138 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact139 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact140 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact141 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ _ fact118 fact140 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact142 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic16 _ _ _ fact136 fact141 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact143 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic24 _ _ _ fact119 fact142 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact144 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic45 _ _ _ fact118 fact125 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact145 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic7 _ _ _ fact144 fact140 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact146 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic25 _ _ _ _ fact127 fact119 fact145 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact147 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic67 _ _ _ _ _ fact118 fact119 fact125 fact132 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact148 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact117 fact134 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact149 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact150 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h261 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h260 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact117 fact134 h261
  exact h260
theorem fact151 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact139 fact147 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact152 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact153 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact154 : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogic45 _ _ _ fact125 fact153 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact155 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h271 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h271
  have h272 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h271
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h272
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h271
    let h_infinite := h272
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact156 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact157 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact156 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact158 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic64 _ _ fact156 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact159 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact160 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact161 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact162 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact163 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact164 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact165 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact166 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact167 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact168 : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact169 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h294 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h294
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h294
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact170 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact169 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact171 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ _ fact166 fact170 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact172 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem fact173 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic54 _ _ _ _ fact159 fact163 fact172 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact174 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact175 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact176 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact159 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact177 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic64 _ _ fact155 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact178 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact160 fact170 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact179 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h312 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h312
  have h313 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h312
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h313
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h312
    let h_infinite := h313
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact180 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic16 _ _ _ fact164 fact179 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact181 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact163 fact180 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact182 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact164 fact179 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact183 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ _ fact162 fact163 fact182 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact184 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact167 fact170 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact185 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact186 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h325 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h324 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic58 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact159 fact172 fact169 h325
  exact h324
theorem fact187 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact176 fact169 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact188 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact173 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact189 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact190 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact191 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic45 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact192 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ _ fact159 fact163 fact157 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact193 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact194 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
theorem fact195 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic0 _ _ fact194 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact196 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact197 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact198 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact199 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact200 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic21 _ _ fact195 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
theorem fact201 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact202 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact203 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact204 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic24 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact205 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact206 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact207 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact201 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact208 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact209 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact210 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact211 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
theorem fact212 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact213 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic36 _ _ _ fact207 fact206 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact214 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic31 _ _ _ fact208 fact203 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact215 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact207 fact203 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact216 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact217 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic16 _ _ _ fact209 fact213 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact218 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic24 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact219 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact220 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact221 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic6 _ _ _ _ _ fact196 fact216 fact220 fact200 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4))
theorem fact222 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition223 : Nonempty TopologyByExample.Helly.Space := by
  have h383 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h383
theorem fact224 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h384 : Nonempty TopologyByExample.Helly.Space := condition223
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact225 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic32 _ _ _ fact222 fact217 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact226 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ _ fact216 fact197 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact227 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h391 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h390 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) fact197 h391
  exact h390
theorem fact228 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact229 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact230 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact231 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)))
theorem fact232 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic87 _ _ _ _ _ fact196 fact216 fact208 fact206 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact233 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic30 _ _ _ fact210 fact212 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact234 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic30 _ _ _ fact208 fact195 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact235 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic11 _ _ _ fact230 fact202 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact236 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic13 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact237 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact238 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact239 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic88 _ _ _ fact237 fact238 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact240 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic15 _ _ fact239 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact241 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem fact242 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact241 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem fact243 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic21 _ _ fact242 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact244 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic15 _ _ fact243 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
theorem fact245 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact246 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h419 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h418 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic3 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact240 h419
  exact h418
theorem fact247 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact248 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact249 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact248 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact250 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact251 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact252 : T1Space TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact253 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic12 _ _ fact252 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact254 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact255 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic18 _ _ _ fact251 fact254 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact256 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic45 _ _ _ fact249 fact253 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact257 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic34 _ _ _ fact251 fact254 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact258 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic30 _ _ _ fact237 fact257 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact259 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic19 _ _ _ _ fact254 fact251 fact258 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact260 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact261 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact262 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic37 _ _ _ _ fact251 fact261 fact254 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact263 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ fact262 fact254 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact264 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem fact265 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact266 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic51 _ _ fact265 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact267 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact268 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h452 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h451 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact267 h452
    exact h451
theorem fact269 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact270 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic51 _ _ fact269 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact271 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic50 _ _ _ fact266 fact270 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact272 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h461 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h460 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic1 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact267 h461
    exact h460
theorem fact273 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact274 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h462 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h459 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic33 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact268 fact272 fact273 h462
    exact h459
theorem fact275 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact276 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact277 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact278 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact279 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic20 _ _ _ fact268 fact278 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact280 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact281 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic35 _ _ _ _ _ fact274 fact276 fact279 fact280 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact282 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic51 _ _ fact281 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact283 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact284 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic13 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact285 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact286 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact287 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic0 _ _ fact286 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact288 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic21 _ _ fact287 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact289 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic66 _ _ fact288 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
theorem fact290 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact291 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic24 _ _ _ fact275 fact290 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact292 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic24 _ _ _ fact275 fact291 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact293 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic66 _ _ fact292 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact294 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic51 _ _ fact273 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact295 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic79 _ _ fact290 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact296 : ¬(Countable (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic31 _ _ _ fact294 fact295 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact297 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic5 _ _ _ fact276 fact291 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact298 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic66 _ _ fact297 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact299 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact300 : ¬(Finite (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact301 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic6 _ _ _ _ _ fact271 fact299 fact300 fact289 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h4 := h4))
theorem fact302 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact303 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact304 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact305 : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogic30 _ _ _ fact304 fact269 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact306 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic51 _ _ fact305 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact307 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic7 _ _ _ fact306 fact300 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) (h2 := h2))
theorem fact308 : ¬(IndiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact309 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact310 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ fact291 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact311 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic8 _ _ _ fact309 fact310 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact312 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic79 _ _ fact311 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact313 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic79 _ _ fact291 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact314 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact315 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic87 _ _ _ _ _ fact271 fact299 fact294 fact296 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact316 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic11 _ _ _ fact285 fact308 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact317 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
theorem fact318 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic51 _ _ fact317 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact319 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition320 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h539 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h539
theorem fact321 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  have _h540 : Nonempty TopologyByExample.FranklinCompact.Space := condition320
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact322 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic13 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact323 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
theorem fact324 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact325 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact326 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact327 : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic89 _ _ _ _ fact319 fact324 fact326 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact328 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact329 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact328 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact330 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic66 _ _ fact329 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact331 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic73 _ _ _ fact326 fact328 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact332 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic79 _ _ fact331 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact333 : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic51 _ _ fact325 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact334 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact335 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic45 _ _ _ fact319 fact334 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact336 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic51 _ _ fact335 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact337 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact338 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic10 _ _ _ _ fact319 fact324 fact317 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
theorem fact339 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic51 _ _ fact338 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
