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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityBoundCoverage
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
import TopologyByExample.Theorems.FortSpaces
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
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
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
public import TopologyByExample.Theorems.SquareConeArcs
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
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
theorem fact2 : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogic0 _ _ fact1 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1))
theorem fact3 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact4 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact6 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact7 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact8 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact9 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogic27 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
theorem fact11 : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact13 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ fact13 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact15 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact16 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ fact15 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffSquare) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(PreirreducibleSpace TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ fact15 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffSquare) :=
  propLogic14 _ _ _ fact6 fact18 (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact21 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ fact21 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogic35 _ _ _ _ _ fact3 fact7 fact22 fact9 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4))
theorem fact24 : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogic11 _ _ _ fact8 fact22 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2))
theorem fact26 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic25 _ _ _ fact7 fact4 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ fact13 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ fact28 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact30 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := by
  have h42 : (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := by
    clear * -
    let X : Type _ := TopologyByExample.AlexandroffSquare
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.AlexandroffSquare)
  have h41 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) := propLogic7 (CompletelyNormalSpace TopologyByExample.AlexandroffSquare) (∃ o : LinearOrder TopologyByExample.AlexandroffSquare, @OrderTopology TopologyByExample.AlexandroffSquare _ o.toPreorder) fact4 h42
  exact h41
theorem fact31 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic21 _ _ _ fact0 fact33 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic32 _ _ _ _ fact3 fact7 fact2 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic30 _ _ _ fact6 fact29 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact37 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact38 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact39 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact40 : T2Space Circle :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact41 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact42 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic62 _ _ _ _ fact38 fact40 fact41 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)))
theorem fact43 : PerfectlyNormalSpace Circle :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact44 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact45 : CompletelyRegularSpace Circle :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact46 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)))
theorem fact47 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic54 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem fact48 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem fact49 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact50 : ¬(DiscreteTopology Circle) :=
  propLogic13 _ _ fact49 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact52 : ¬(Countable Circle) :=
  propLogic91 _ _ _ fact50 fact51 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact53 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact54 : TopologicalSpace.SeparableSpace Circle :=
  propLogic17 _ _ _ fact53 fact38 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact55 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle)))
theorem fact56 : SequentialSpace Circle :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem fact57 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact58 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact59 : TopologyByExample.DyadicSpace Circle :=
  propLogic54 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
theorem fact60 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact61 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact60 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact62 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact61 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact63 : ¬(ExtremallyDisconnected Circle) :=
  propLogic33 _ _ _ fact40 fact62 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Circle)))
theorem fact64 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact65 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic85 _ _ _ fact59 fact64 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
theorem fact66 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic12 _ _ _ _ fact45 fact40 fact65 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)))
theorem fact67 : FrechetUrysohnSpace Circle :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact68 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)))
theorem fact69 : SecondCountableTopology Circle :=
  propLogic54 _ _ _ fact39 fact54 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact70 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)))
theorem fact71 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact72 : TopologyByExample.RadialSpace Circle :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)))
theorem fact73 : RegularSpace Circle :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact74 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic15 _ _ _ fact71 fact50 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact75 : SeqCompactSpace Circle :=
  propLogic17 _ _ _ fact56 fact58 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact76 : T1Space Circle :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact77 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic17 _ _ _ fact54 fact73 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Circle)))
theorem fact78 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic89 _ _ _ _ _ fact38 fact40 fact39 fact49 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact79 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space ≤ Cardinal.continuum) := TopologyByExample.ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum
theorem fact80 : ¬(Cardinal.mk TopologyByExample.ConnectedLexicographicCubeKappa.Space < Cardinal.continuum) :=
  propLogic7 _ _ fact79 (fun h1 ↦ «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)) (h1 := h1))
theorem fact81 : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.compactSpace
theorem fact82 : ∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder := TopologyByExample.ConnectedLexicographicCubeKappa.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact83 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h124 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h123 : CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic0 (CompletelyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact82 h124
    exact h123
theorem fact84 : T2Space TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.t2Space
theorem fact85 : TopologyByExample.RealcompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic54 _ _ _ fact81 fact84 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact86 : CompletelyRegularSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact87 : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.preconnectedSpace
theorem fact88 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact89 : TopologyByExample.WeightAtMostContinuum TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.weightAtMostContinuum
theorem fact90 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic25 _ _ _ fact89 fact79 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact91 : ¬(Countable TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact92 : ¬(FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic68 _ _ _ _ fact81 fact84 fact79 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact93 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h138 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h135 : ¬(∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic45 (∀ S : Set (Set TopologyByExample.ConnectedLexicographicCubeKappa.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact82 fact92 h138
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact94 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h140 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h139 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic45 (TopologyByExample.CountablyTightSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact82 fact92 h140
  exact h139
theorem fact95 : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact96 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic7 _ _ fact93 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact97 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic7 _ _ fact90 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact98 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.hasNontrivialConvergentSequence
theorem fact99 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact100 : ¬(ExtremallyDisconnected TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic10 _ _ _ fact84 fact99 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact101 : ¬(TopologyByExample.FSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic12 _ _ _ _ fact86 fact84 fact98 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact102 : ¬(Finite TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic69 _ _ fact98 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact103 : ¬(SequentialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic70 _ _ _ _ fact84 fact89 fact79 (fun _ _ _ ↦ «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact104 : ¬(FrechetUrysohnSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic13 _ _ fact103 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact105 : T1Space TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition106 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  have h162 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := TopologyByExample.ConnectedLexicographicCubeKappa.nonempty
  exact h162
theorem fact107 : TopologyByExample.HasClosedPoint TopologyByExample.ConnectedLexicographicCubeKappa.Space :=
  have _h163 : Nonempty TopologyByExample.ConnectedLexicographicCubeKappa.Space := condition106
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact108 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
  have h166 : (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := h2) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    | exact («conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space)
  have h165 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := propLogic71 (CompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (FirstCountableTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) fact81 fact82 fact92 h166
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact109 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h170 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h169 : TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic3 (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact82 h170
    exact h169
theorem fact110 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic72 _ _ _ _ fact84 fact109 fact79 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact111 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic13 _ _ fact110 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact112 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h174 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h173 : LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic17 (PreconnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact82 fact87 h174
    exact h173
theorem fact113 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact114 : ¬(PerfectlyNormalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic30 _ _ _ fact95 fact92 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact115 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic25 _ _ _ fact89 fact79 (fun _ _ ↦ «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact116 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := by
  first
  | infer_instance
  |
    have h182 : (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) → (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ConnectedLexicographicCubeKappa.Space
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space)
    have h181 : SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space := propLogic17 (CountablyCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) (∃ o : LinearOrder TopologyByExample.ConnectedLexicographicCubeKappa.Space, @OrderTopology TopologyByExample.ConnectedLexicographicCubeKappa.Space _ o.toPreorder) (SeqCompactSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) fact82 fact95 h182
    exact h181
theorem fact117 : ¬(ZeroDimensionalSpace TopologyByExample.ConnectedLexicographicCubeKappa.Space) :=
  propLogic30 _ _ _ fact112 fact114 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ConnectedLexicographicCubeKappa.Space)))
theorem fact118 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
theorem fact119 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact120 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
theorem fact121 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
theorem fact122 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
theorem fact123 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic79 _ _ _ _ _ fact119 fact120 fact121 fact122 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4))
theorem fact124 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic18 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact125 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic18 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact126 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic54 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact127 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic14 _ _ _ fact120 fact122 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact128 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic81 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic13 _ _ fact128 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact130 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
theorem fact131 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic22 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact132 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
theorem fact133 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
theorem fact134 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic10 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact135 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic30 _ _ _ fact120 fact134 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact136 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic14 _ _ _ fact130 fact135 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
theorem fact137 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic13 _ _ fact128 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact138 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic18 _ _ fact126 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact139 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic71 _ _ _ _ fact120 fact121 fact128 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact140 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic13 _ _ fact133 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact141 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact142 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic81 _ _ _ fact126 fact122 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact143 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic26 _ _ _ _ fact120 fact121 fact142 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact144 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic25 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact145 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic8 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact146 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact147 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact148 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic50 _ _ _ _ fact121 fact146 fact147 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact149 : CompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.compactSpace
theorem fact150 : T2Space TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.t2Space
theorem fact151 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_weightAtMostContinuum
theorem fact152 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ _ fact149 fact150 fact151 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3))
theorem fact153 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraTwoToC.countableChainCondition
theorem fact154 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic92 _ _ _ _ _ fact149 fact150 fact153 fact151 (fun _ _ h3 h4 ↦ «conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h3 := h3) (h4 := h4))
theorem fact155 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic18 _ _ fact154 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact156 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraTwoToC.Space := TopologyByExample.MeasureAlgebraTwoToC.extremallyDisconnected
theorem fact157 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic54 _ _ _ fact156 fact150 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact158 : ¬(Finite TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_finite
theorem fact159 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic14 _ _ _ fact149 fact158 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact160 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic81 _ _ _ fact157 fact159 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact161 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic13 _ _ fact160 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact162 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic93 _ _ _ _ _ fact149 fact150 fact153 fact151 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
theorem fact163 : CountablyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact164 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic18 _ _ fact157 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact165 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic23 _ _ _ fact158 fact164 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
theorem fact166 : T1Space TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact167 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic24 _ _ _ _ fact149 fact166 fact152 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact168 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic7 _ _ fact167 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact169 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic14 _ _ _ fact153 fact168 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h2 := h2))
theorem fact170 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) := TopologyByExample.MeasureAlgebraTwoToC.not_separableSpace
theorem fact171 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic13 _ _ fact170 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact172 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact173 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic93 _ _ _ _ _ fact149 fact150 fact153 fact151 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-sequentially-compact-ccc-implies-weight-at-most-c» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)) (h4 := h4))
theorem fact174 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraTwoToC.Space) :=
  propLogic14 _ _ _ fact163 fact173 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact175 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic8 _ _ _ fact156 fact150 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact176 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact177 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact178 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraTwoToC.Space :=
  propLogic50 _ _ _ _ fact150 fact176 fact177 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraTwoToC.Space)))
theorem fact179 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact180 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact181 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact182 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact183 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact184 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic63 _ _ _ _ fact181 fact182 fact183 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition185 : Nonempty (ℕ → Bool) := by
  have h288 : Nonempty (ℕ → Bool) := inferInstance
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition186 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h290 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h290
theorem fact187 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h289 : Nonempty (ℕ → Bool) := condition185
  have _h291 : Nonempty TopologyByExample.FortTwoToC.Space := condition186
  propLogic94 _ _ _ fact184 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact188 : Finite Bool :=
  have h297 : Finite Bool := inferInstance
  let : Finite Bool := h297
  (by
    let X := Bool
    let h_finite := h297
    exact (inferInstance))
theorem fact189 : CompactSpace Bool :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact190 : CompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact189 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact191 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic52 _ _ _ fact190 fact181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact192 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact193 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact194 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ fact183 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact195 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic65 _ _ _ _ _ fact181 fact182 fact193 fact194 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact196 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact192 fact195 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact197 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact198 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact199 : T2Space Bool :=
  propLogic3 _ _ fact198 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact200 : T1Space Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact201 : T1Space (ℕ → Bool) :=
  propLogic2 _ _ fact200 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact202 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact203 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact204 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact205 : FirstCountableTopology (ℕ → Bool) :=
  propLogic2 _ _ fact204 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact206 : ¬(Subsingleton Bool) :=
  have h327 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h327
  (by
    let X := Bool
    let h_nontrivial := h327
    exact (not_subsingleton X))
theorem fact207 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic16 _ _ fact206 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact208 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic53 _ _ _ _ _ _ _ _ _ fact196 fact201 fact205 fact207 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact209 : T2Space (ℕ → Bool) :=
  propLogic2 _ _ fact199 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact210 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic52 _ _ _ fact209 fact182 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact211 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact212 : SeqCompactSpace Bool :=
  propLogic8 _ _ _ fact189 fact211 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact213 : SeqCompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact212 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact214 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic8 _ _ _ fact181 fact193 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact215 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic52 _ _ _ fact213 fact214 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact216 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic27 _ _ _ fact210 fact215 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact217 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic54 _ _ _ fact189 fact198 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact218 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact219 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact220 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic52 _ _ _ fact219 fact180 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact221 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact222 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic30 _ _ _ fact221 fact194 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact223 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h357 : Nonempty (ℕ → Bool) := condition185
  propLogic46 _ _ fact222 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact224 : SecondCountableTopology (ℕ → Bool) :=
  propLogic2 _ _ fact203 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact225 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact226 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact227 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact228 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact229 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact230 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic55 _ _ _ _ _ _ _ fact190 fact209 fact226 fact229 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact231 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h374 : Nonempty (ℕ → Bool) := condition185
  propLogic46 _ _ fact195 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact232 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact233 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic25 _ _ _ fact210 fact208 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact234 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact222 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact235 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ fact234 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact236 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h385 : Nonempty (ℕ → Bool) := condition185
  have _h386 : Nonempty TopologyByExample.FortTwoToC.Space := condition186
  propLogic56 _ _ _ fact235 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact237 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic25 _ _ _ fact193 fact194 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact238 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact181 fact237 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact239 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h394 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h389 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic21 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact180 fact238 h394
  exact h389
theorem fact240 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h395 : Nonempty (ℕ → Bool) := condition185
  have _h396 : Nonempty TopologyByExample.FortTwoToC.Space := condition186
  propLogic57 _ _ _ _ _ fact181 fact239 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact241 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h399 : Nonempty (ℕ → Bool) := condition185
  propLogic46 _ _ fact196 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact242 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic3 _ _ fact232 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact243 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic16 _ _ fact206 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact244 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h406 : Nonempty (ℕ → Bool) := condition185
  have _h407 : Nonempty TopologyByExample.FortTwoToC.Space := condition186
  propLogic58 _ _ _ fact243 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact245 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h410 : Nonempty (ℕ → Bool) := condition185
  propLogic46 _ _ fact234 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact246 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic59 _ _ _ _ _ _ _ _ _ fact190 fact209 fact205 fact228 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact247 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h415 : Nonempty (ℕ → Bool) := condition185
  have _h416 : Nonempty TopologyByExample.FortTwoToC.Space := condition186
  propLogic94 _ _ _ fact183 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact248 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact249 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact248 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact250 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact251 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact252 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic64 _ _ _ _ fact251 fact182 fact193 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact253 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic52 _ _ _ fact249 fact252 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact254 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact255 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact256 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact257 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic76 _ _ _ fact255 fact256 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact258 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic46 _ _ fact257 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact259 : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem fact260 : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogic0 _ _ fact259 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem fact261 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact260 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact262 : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic46 _ _ fact261 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
theorem fact263 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact264 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h441 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h440 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogic7 (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) fact258 h441
  exact h440
theorem fact265 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact263 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact266 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact267 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact266 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact268 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact269 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact270 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact271 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic47 _ _ _ fact269 fact270 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact272 : RegularSpace TopologyByExample.RationalSequence :=
  propLogic34 _ _ _ fact269 fact270 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem fact273 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogic17 _ _ _ fact255 fact272 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact274 : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ _ fact270 fact269 fact273 («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact275 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact276 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact275 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact277 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic50 _ _ _ _ fact269 fact276 fact270 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact278 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic51 _ _ _ fact277 fact270 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact279 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact280 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact281 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic95 _ _ _ fact279 fact280 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact282 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact283 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact284 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
theorem fact285 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact286 : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ fact279 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact287 : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ fact286 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact288 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogic79 _ _ _ _ _ fact284 fact282 fact285 fact287 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4))
theorem fact289 : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
theorem fact290 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic25 _ _ _ fact289 fact281 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact291 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact292 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) :=
  propLogic22 _ _ fact288 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact293 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact294 : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact295 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ fact290 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact296 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
theorem fact297 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact298 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic24 _ _ _ _ fact282 fact297 fact281 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact299 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact300 : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic26 _ _ _ _ fact282 fact285 fact299 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact301 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogic13 _ _ fact300 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact302 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact303 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic18 _ _ fact302 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact304 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic25 _ _ _ fact285 fact283 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact305 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact306 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic13 _ _ fact305 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact307 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h495 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * -
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h494 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogic7 (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) fact283 h495
  exact h494
theorem fact308 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic7 _ _ fact283 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact309 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic13 _ _ fact308 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact310 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact311 : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogic14 _ _ _ fact293 fact299 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact312 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact313 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact314 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h504 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h503 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact313 h504
    exact h503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition315 : Nonempty TopologyByExample.DoubleArrow := by
  have h505 : Nonempty TopologyByExample.DoubleArrow := inferInstance
  exact h505
theorem fact316 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h506 : Nonempty TopologyByExample.DoubleArrow := condition315
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact317 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h513 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h512 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact313 h513
    exact h512
theorem fact318 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact319 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h514 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h511 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic39 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact314 fact317 fact318 h514
    exact h511
theorem fact320 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact321 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact322 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact323 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact324 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic54 _ _ _ fact314 fact323 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact325 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact326 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic61 _ _ _ _ _ fact319 fact321 fact324 fact325 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact327 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact326 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact328 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact329 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic41 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact330 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact331 : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem fact332 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogic0 _ _ fact331 (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact333 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic5 _ _ fact332 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)))
theorem fact334 : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic60 _ _ fact333 («conditional_rule.uniform-cone-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)))
theorem fact335 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact336 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact320 fact335 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact337 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact320 fact336 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact338 : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic60 _ _ fact337 («conditional_rule.uniform-cone-corson-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact339 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact321 fact336 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact340 : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic60 _ _ fact339 («conditional_rule.uniform-cone-eberlein-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact341 : ¬(TopologyByExample.FSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h547 : Nonempty TopologyByExample.DoubleArrow := condition315
  propLogic4 _ («conditional_rule.uniform-cone-not-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem fact342 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact318 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact343 : FrechetUrysohnSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact344 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  have _h554 : Nonempty TopologyByExample.DoubleArrow := condition315
  propLogic41 _ («conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleArrow)))
theorem fact345 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic78 _ _ fact336 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact346 : TopologyByExample.RadialSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact347 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h561 : Nonempty TopologyByExample.DoubleArrow := condition315
  propLogic4 _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.DoubleArrow)))
theorem fact348 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic78 _ _ fact335 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact349 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact350 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h569 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h566 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic17 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact317 fact349 h569
    exact h566
theorem fact351 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic2 _ _ fact350 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact352 : T2Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact353 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  have _h574 : Nonempty TopologyByExample.DoubleArrow := condition315
  propLogic4 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared03
