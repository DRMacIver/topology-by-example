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
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.PowerCardinalities
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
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
theorem fact0 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact1 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact2 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact3 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact4 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact5 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact6 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact3 fact4 fact5 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
theorem fact7 : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact8 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact9 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact10 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact11 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic32 _ _ _ _ fact9 fact4 fact10 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact12 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact5 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact13 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact12 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact14 : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic19 _ _ _ fact11 fact13 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact15 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact16 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact5 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact17 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic21 _ _ _ fact0 fact16 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact18 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact19 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact20 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact21 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact22 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic64 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact23 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic29 _ _ _ fact10 fact16 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact24 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ _ fact18 fact22 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact25 : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogic19 _ _ _ fact4 fact24 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact26 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact12 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact27 : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ _ _ fact3 fact4 fact26 fact15 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4))
theorem fact28 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic38 _ _ _ _ _ fact3 fact4 fact10 fact16 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact29 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact30 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic22 _ _ _ fact29 fact24 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact31 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ fact17 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact32 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic9 _ _ fact31 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact33 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact3 fact23 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact34 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h60 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h57 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic34 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact2 fact33 h60
  exact h57
theorem fact35 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact21 fact28 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact36 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact37 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic11 _ _ _ fact3 fact10 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact38 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h68 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h68
  have h69 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h68
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h69
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h68
    let h_infinite := h69
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact39 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem fact40 : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact39 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact41 : ¬(Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) < Cardinal.continuum) :=
  propLogic64 _ _ fact39 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem fact42 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact43 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact44 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact45 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact46 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact47 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact48 : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic58 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact49 : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem fact50 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact51 : ¬(Countable (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact52 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h91 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h91
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h91
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem fact53 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact54 : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic3 _ _ _ fact49 fact53 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact55 : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem fact56 : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic75 _ _ _ _ fact42 fact46 fact55 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact57 : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact58 : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact59 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact60 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic64 _ _ fact38 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact61 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact43 fact53 (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact62 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h109 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h109
  have h110 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h109
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h110
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h109
    let h_infinite := h110
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact63 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact47 fact62 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact64 : ¬(ExtremallyDisconnected (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic19 _ _ _ fact46 fact63 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ _ fact47 fact62 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact66 : ¬(TopologyByExample.FSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic51 _ _ _ _ fact45 fact46 fact65 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact67 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact50 fact53 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact68 : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact67 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact69 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h122 : (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) → (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1 h2 h3
    let : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h1
    let : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ)))
  have h121 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogic78 (CompactSpace (OnePoint (WithDiscreteTopology ℝ))) (FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) (TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ))) (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) fact42 fact55 fact52 h122
  exact h121
theorem fact70 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact59 fact52 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact71 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact72 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact73 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact74 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic31 _ _ _ _ fact42 fact46 fact40 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact75 : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem fact76 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact77 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact78 : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ fact77 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact79 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact80 : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact81 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact82 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact83 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact82 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact84 : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact82 fact76 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact85 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact86 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact87 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact88 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact89 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact90 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact91 : TopologyByExample.ArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.arcConnectedSpace
theorem fact92 : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
theorem fact93 : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogic0 _ _ fact92 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact94 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact95 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact96 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact97 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact98 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogic5 _ _ fact93 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
theorem fact99 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact100 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic8 _ _ fact95 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact101 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact100 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact102 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogic19 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact103 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact104 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact103 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact105 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact106 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact107 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact108 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact109 : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
theorem fact110 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact94 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact111 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic26 _ _ _ fact105 fact104 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact112 : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogic15 _ _ _ fact106 fact101 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem fact113 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogic18 _ _ _ fact105 fact101 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact114 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact115 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Helly.Space) :=
  propLogic13 _ _ _ fact107 fact111 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact116 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogic19 _ _ _ fact114 fact115 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact117 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic8 _ _ fact103 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact118 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact117 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact119 : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogic20 _ _ _ _ _ fact94 fact114 fact118 fact98 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4))
theorem fact120 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition121 : Nonempty TopologyByExample.Helly.Space := by
  have h190 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h190
theorem fact122 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h191 : Nonempty TopologyByExample.Helly.Space := condition121
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact123 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogic22 _ _ _ fact120 fact115 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact124 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic29 _ _ _ fact114 fact95 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact125 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h198 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h197 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogic8 (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) fact95 h198
  exact h197
theorem fact126 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact127 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact128 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact129 : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact107 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)))
theorem fact130 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogic87 _ _ _ _ _ fact94 fact114 fact106 fact104 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact131 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic27 _ _ _ fact108 fact110 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact132 : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogic27 _ _ _ fact106 fact93 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact133 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic21 _ _ _ fact128 fact100 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact134 : ¬(Cardinal.mk TopologyByExample.LexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.LexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact135 : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.compactSpace
theorem fact136 : ∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.LexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact137 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h214 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h213 : CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact136 h214
    exact h213
theorem fact138 : ZeroDimensionalSpace TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.zeroDimensionalSpace
theorem fact139 : CompletelyRegularSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact140 : ¬(PreconnectedSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_preconnectedSpace
theorem fact141 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact142 : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.weightAtMostContinuum
theorem fact143 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic29 _ _ _ fact142 fact134 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact144 : T2Space TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.t2Space
theorem fact145 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicCubeKappa.Space) := TopologyByExample.LexicographicCubeKappa.not_scatteredSpace
theorem fact146 : ¬(Countable TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic16 _ _ _ _ fact135 fact144 fact145 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact147 : ¬(FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic60 _ _ _ _ fact135 fact144 fact134 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact148 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h226 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h223 : ¬(∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic17 (∀ S : Set (Set TopologyByExample.LexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact136 fact147 h226
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact149 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h228 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h227 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic17 (TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact136 fact147 h228
  exact h227
theorem fact150 : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact151 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ fact148 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact152 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ fact143 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact153 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.LexicographicCubeKappa.Space := TopologyByExample.LexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact154 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact155 : ¬(ExtremallyDisconnected TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic19 _ _ _ fact144 fact154 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact156 : ¬(TopologyByExample.FSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic51 _ _ _ _ fact139 fact144 fact153 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact157 : ¬(Finite TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic41 _ _ fact153 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact158 : ¬(SequentialSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic61 _ _ _ _ fact144 fact142 fact134 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact159 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic9 _ _ fact158 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact160 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
  have h248 : (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.LexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space)
  have h247 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) := propLogic62 (CompactSpace TopologyByExample.LexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.LexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) fact135 fact136 fact147 h248
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact161 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h252 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h251 : TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicCubeKappa.Space) fact136 h252
    exact h251
theorem fact162 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic63 _ _ _ _ fact144 fact161 fact134 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact163 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic9 _ _ fact162 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact164 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic8 _ _ fact147 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
theorem fact165 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicCubeKappa.Space) :=
  propLogic21 _ _ _ fact150 fact147 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h260 : (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space)
    have h259 : SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space := propLogic27 (CountablyCompactSpace TopologyByExample.LexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.LexicographicCubeKappa.Space, @OrderTopology TopologyByExample.LexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicCubeKappa.Space) fact136 fact150 h260
    exact h259
theorem fact167 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
theorem fact168 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2 _ _ fact167 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact169 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
theorem fact170 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
theorem fact171 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
theorem fact172 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic82 _ _ _ _ _ fact168 fact169 fact170 fact171 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4))
theorem fact173 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic85 _ _ fact172 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact174 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic85 _ _ fact172 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact175 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic6 _ _ _ fact167 fact170 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact176 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic18 _ _ _ fact169 fact171 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact177 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic84 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact178 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ fact177 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact179 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
theorem fact180 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic64 _ _ fact172 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact181 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
theorem fact182 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
theorem fact183 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic19 _ _ _ fact181 fact182 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact184 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic21 _ _ _ fact169 fact183 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact185 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic18 _ _ _ fact179 fact184 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
theorem fact186 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ fact177 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact187 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic85 _ _ fact175 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact188 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic62 _ _ _ _ fact169 fact170 fact177 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact189 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic9 _ _ fact182 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact190 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic8 _ _ fact174 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact191 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic84 _ _ _ fact175 fact171 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact192 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic86 _ _ _ _ fact169 fact170 fact191 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact193 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic29 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact194 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic11 _ _ _ fact167 fact170 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact195 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact196 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact197 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic28 _ _ _ _ fact170 fact195 fact196 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact198 : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
theorem fact199 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
theorem fact200 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
theorem fact201 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic14 _ _ _ _ fact198 fact199 fact200 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3))
theorem fact202 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
theorem fact203 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic88 _ _ _ _ _ fact198 fact199 fact202 fact200 (fun _ _ h3 h4 ↦ «conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) (h4 := h4))
theorem fact204 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic85 _ _ fact203 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact205 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
theorem fact206 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic6 _ _ _ fact205 fact199 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact207 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
theorem fact208 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic18 _ _ _ fact198 fact207 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact209 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic84 _ _ _ fact206 fact208 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact210 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ fact209 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact211 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic89 _ _ _ _ _ fact198 fact199 fact202 fact200 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
theorem fact212 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic85 _ _ fact206 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact213 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic90 _ _ _ fact207 fact212 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
theorem fact214 : T1Space TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact215 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic83 _ _ _ _ fact198 fact214 fact201 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact216 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic8 _ _ fact215 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact217 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic18 _ _ _ fact202 fact216 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
theorem fact218 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
theorem fact219 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic9 _ _ fact218 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact220 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic8 _ _ fact204 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact221 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic8 _ _ fact211 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact222 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic89 _ _ _ _ _ fact198 fact199 fact202 fact200 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
theorem fact223 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic11 _ _ _ fact205 fact199 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact224 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact225 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact226 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic28 _ _ _ _ fact199 fact224 fact225 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact227 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
theorem fact228 : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogic0 _ _ fact227 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
theorem fact229 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogic37 _ _ _ fact228 fact40 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
theorem fact230 : Finite Bool :=
  have h361 : Finite Bool := inferInstance
  let : Finite Bool := h361
  (by
    let X := Bool
    let h_finite := h361
    exact (inferInstance))
theorem fact231 : CompactSpace Bool :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact232 : CompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact231 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact233 : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact232 fact42 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact234 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact235 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact236 : T2Space Bool :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact237 : T1Space Bool :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact238 : T1Space (ℕ → Bool) :=
  propLogic1 _ _ fact237 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact239 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact240 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact241 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact242 : FirstCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact241 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact243 : ¬(Subsingleton Bool) :=
  have h383 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h383
  (by
    let X := Bool
    let h_nontrivial := h383
    exact (not_subsingleton X))
theorem fact244 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic7 _ _ fact243 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact245 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic39 _ _ _ _ _ _ _ _ _ fact70 fact238 fact242 fact244 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact246 : T2Space (ℕ → Bool) :=
  propLogic1 _ _ fact236 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact247 : SecondCountableTopology (ℕ → Bool) :=
  propLogic1 _ _ fact240 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact248 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact249 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact250 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic40 _ _ _ _ _ _ _ fact232 fact246 fact249 fact58 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact251 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic41 _ _ fact250 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact252 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic6 _ _ _ fact231 fact235 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact253 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact254 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact255 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact254 fact50 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition256 : Nonempty (ℕ → Bool) := by
  have h407 : Nonempty (ℕ → Bool) := inferInstance
  exact h407
theorem fact257 : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h408 : Nonempty (ℕ → Bool) := condition256
  propLogic10 _ _ fact54 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact258 : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h411 : Nonempty (ℕ → Bool) := condition256
  propLogic10 _ _ fact52 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact259 : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact260 : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact246 fact46 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact261 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic29 _ _ _ fact260 fact245 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition262 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h421 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h421
theorem fact263 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h420 : Nonempty (ℕ → Bool) := condition256
  have _h422 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition262
  propLogic42 _ _ _ fact68 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact264 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h425 : Nonempty (ℕ → Bool) := condition256
  have _h426 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition262
  propLogic43 _ _ _ _ _ fact42 fact69 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact265 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h429 : Nonempty (ℕ → Bool) := condition256
  propLogic10 _ _ fact70 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact266 : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem fact267 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact243 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact268 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h436 : Nonempty (ℕ → Bool) := condition256
  have _h437 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition262
  propLogic44 _ _ _ fact267 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact269 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h440 : Nonempty (ℕ → Bool) := condition256
  propLogic10 _ _ fact67 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact270 : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic45 _ _ _ _ _ _ _ _ _ fact232 fact246 fact242 fact57 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact271 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact272 : SeqCompactSpace Bool :=
  propLogic11 _ _ _ fact231 fact271 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact273 : SeqCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact272 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact274 : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact273 fact47 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact275 : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact276 : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
theorem fact277 : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact276 fact74 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact278 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact279 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact278 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact280 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact279 fact44 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact281 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
theorem fact282 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
theorem fact283 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
theorem fact284 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact285 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
theorem fact286 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic6 _ _ _ fact283 fact285 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact287 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic85 _ _ fact286 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact288 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic8 _ _ fact282 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact289 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic11 _ _ _ fact283 fact285 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact290 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact291 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact292 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
theorem fact293 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic28 _ _ _ _ fact285 fact290 fact291 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact294 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
theorem fact295 : Cardinal.mk (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) ≤ Cardinal.continuum :=
  propLogic1 _ _ fact294 («conditional_rule.uniform-cone-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact296 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition297 : Nonempty TopologyByExample.FranklinCompact.Space := by
  have h483 : Nonempty TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.nonempty_space
  exact h483
theorem fact298 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  have _h484 : Nonempty TopologyByExample.FranklinCompact.Space := condition297
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact299 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic57 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact300 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))))
theorem fact301 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact302 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact303 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact304 : TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic91 _ _ _ _ fact296 fact301 fact303 («conditional_rule.uniform-cone-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact305 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact306 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic9 _ _ fact305 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact307 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic4 _ _ fact306 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact308 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic30 _ _ _ fact303 fact305 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact309 : ¬(TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space))) :=
  propLogic49 _ _ fact308 («conditional_rule.uniform-cone-radial-reflection» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact310 : SequentialSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact302 («conditional_rule.uniform-cone-sequential» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact311 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact312 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic11 _ _ _ fact296 fact311 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact313 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact312 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact314 : T2Space (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact315 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic31 _ _ _ _ fact296 fact301 fact294 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
theorem fact316 : TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone (TopologyByExample.FranklinCompact.Space)) :=
  propLogic1 _ _ fact315 («conditional_rule.uniform-cone-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared02
