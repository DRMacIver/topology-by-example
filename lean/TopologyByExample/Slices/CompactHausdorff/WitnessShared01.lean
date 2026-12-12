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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.OrdinalCardinalities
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
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WeightBounds
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact2 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact3 : T2Space Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact4 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact5 : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogic68 _ _ _ _ fact1 fact3 fact4 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)))
theorem fact6 : PerfectlyNormalSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact7 : CompletelyNormalSpace Circle :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact8 : CompletelyRegularSpace Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact9 : ¬(TopologyByExample.ContainsBetaNat Circle) :=
  propLogic21 _ _ fact7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (Circle)))
theorem fact10 : TopologyByExample.EberleinCompactSpace Circle :=
  propLogic20 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem fact11 : TopologyByExample.CorsonCompactSpace Circle :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem fact12 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact13 : ¬(DiscreteTopology Circle) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact14 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact15 : ¬(Countable Circle) :=
  propLogic69 _ _ _ fact13 fact14 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : TopologicalSpace.SeparableSpace Circle :=
  propLogic30 _ _ _ fact16 fact1 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact18 : ∀ S : Set (Set Circle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle)))
theorem fact19 : FrechetUrysohnSpace Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact20 : SequentialSpace Circle :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact21 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact22 : CountablyCompactSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact23 : TopologyByExample.DyadicSpace Circle :=
  propLogic20 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
theorem fact24 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact25 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact26 : ¬(TotallySeparatedSpace Circle) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact27 : ¬(ExtremallyDisconnected Circle) :=
  propLogic31 _ _ _ fact3 fact26 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Circle)))
theorem fact28 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact29 : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogic70 _ _ _ fact23 fact28 (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
theorem fact30 : ¬(TopologyByExample.FSpace Circle) :=
  propLogic25 _ _ _ _ fact8 fact3 fact29 (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (Circle)))
theorem fact31 : TopologyByExample.HereditarilyParacompactSpace Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (Circle)))
theorem fact32 : SecondCountableTopology Circle :=
  propLogic20 _ _ _ fact2 fact17 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact33 : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Circle)))
theorem fact34 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact35 : TopologyByExample.RadialSpace Circle :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)))
theorem fact36 : RegularSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact37 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic36 _ _ _ fact34 fact13 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact38 : SeqCompactSpace Circle :=
  propLogic30 _ _ _ fact20 fact22 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact39 : T1Space Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact40 : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogic30 _ _ _ fact17 fact36 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Circle)))
theorem fact41 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic71 _ _ _ _ _ fact1 fact3 fact2 fact12 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact42 : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
theorem fact43 : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact44 : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact45 : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact46 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
theorem fact47 : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogic38 _ _ _ _ fact44 fact45 fact46 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h3 := h3))
theorem fact48 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
theorem fact49 : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic34 _ _ _ fact48 fact45 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact50 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
theorem fact51 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic21 _ _ fact49 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact52 : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact53 : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact54 : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic72 _ _ _ _ _ fact44 fact45 fact53 fact47 (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact55 : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact56 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact57 : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact58 : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact59 : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact60 : ¬(DiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic5 _ _ _ fact44 fact59 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact61 : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact62 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic16 _ _ _ fact53 fact60 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact63 : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic24 _ _ _ fact45 fact62 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact64 : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic6 _ _ _ _ _ fact44 fact45 fact59 fact51 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem fact65 : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact66 : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic44 _ _ _ _ fact44 fact65 fact47 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition67 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h110 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h110
theorem fact68 : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h111 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := condition67
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact69 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic32 _ _ _ fact65 fact62 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem fact70 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact71 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic29 _ _ _ _ fact45 fact70 fact47 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact72 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact73 : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact74 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h124 : (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) → (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space)
  have h123 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogic73 (TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space) (FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) fact56 fact66 h124
  exact h123
theorem fact75 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact76 : ParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact77 : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ _ fact57 fact66 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ _ fact50 fact73 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact79 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic74 _ _ _ _ fact76 fact45 fact78 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact80 : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic30 _ _ _ fact55 fact57 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact81 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic11 _ _ _ fact50 fact60 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact82 : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact83 : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
theorem fact84 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact85 : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
theorem fact86 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact87 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact88 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact89 : TotallyDisconnectedSpace TopologyByExample.FranklinCompact.Space :=
  propLogic45 _ _ _ fact86 fact88 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact90 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact91 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic11 _ _ _ fact84 fact90 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact92 : ¬(DiscreteTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact93 : ¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic24 _ _ _ fact89 fact92 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact94 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic21 _ _ fact83 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact95 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact96 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact97 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact98 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact99 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
theorem fact100 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact101 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact102 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact103 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic5 _ _ _ fact100 fact91 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
theorem fact104 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic45 _ _ _ fact84 fact86 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact105 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic8 _ _ _ fact87 fact90 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact106 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic16 _ _ _ fact104 fact105 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact107 : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogic24 _ _ _ fact87 fact106 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact108 : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic6 _ _ _ _ _ fact84 fact87 fact105 fact94 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4))
theorem fact109 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact110 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogic7 _ _ _ fact104 fact105 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
theorem fact111 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic8 _ _ _ fact87 fact85 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact112 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h180 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h179 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogic3 (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) fact85 h180
  exact h179
theorem fact113 : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact114 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact115 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic73 _ _ _ fact102 fact95 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact116 : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic10 _ _ _ _ fact84 fact87 fact83 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
theorem fact117 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogic75 _ _ _ _ fact113 fact87 fact86 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact118 : ExtremallyDisconnected TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.extremallyDisconnected
theorem fact119 : TopologyByExample.FSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact120 : CompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.compactSpace
theorem fact121 : T2Space TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.t2Space
theorem fact122 : ¬(Finite TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_finite
theorem fact123 : TopologyByExample.ContainsBetaNat TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic63 _ _ _ _ _ fact119 fact120 fact121 fact122 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h4 := h4))
theorem fact124 : ¬(Cardinal.mk TopologyByExample.MeasureAlgebraStoneSpace.Space ≤ Cardinal.continuum) :=
  propLogic40 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact125 : ¬(CompletelyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic40 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact126 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic20 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact127 : ¬(DiscreteTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic5 _ _ _ fact120 fact122 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact128 : ¬(FrechetUrysohnSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic41 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact129 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact130 : ∀ S : Set (Set TopologyByExample.MeasureAlgebraStoneSpace.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := TopologyByExample.MeasureAlgebraStoneSpace.countableChainCondition
theorem fact131 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic64 _ _ fact123 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact132 : TopologyByExample.WeightAtMostContinuum TopologyByExample.MeasureAlgebraStoneSpace.Space := TopologyByExample.MeasureAlgebraStoneSpace.weightAtMostContinuum
theorem fact133 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) := TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace
theorem fact134 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic24 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact135 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic11 _ _ _ fact120 fact134 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact136 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic5 _ _ _ fact130 fact135 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)) (h2 := h2))
theorem fact137 : ¬(FirstCountableTopology TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact138 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic40 _ _ fact126 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact139 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic28 _ _ _ _ fact120 fact121 fact128 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact140 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact141 : ¬(PerfectlyNormalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact142 : ¬(SeqCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic41 _ _ _ fact126 fact122 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact143 : ¬(TopologyByExample.RadialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic65 _ _ _ _ fact120 fact121 fact142 (fun _ _ _ ↦ «conditional_rule.radial-compact-t2-implies-sequentially-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact144 : ¬(SequentialSpace TopologyByExample.MeasureAlgebraStoneSpace.Space) :=
  propLogic8 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact145 : TotallySeparatedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic45 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact146 : TotallyDisconnectedSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact147 : WeaklyLocallyCompactSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact148 : ZeroDimensionalSpace TopologyByExample.MeasureAlgebraStoneSpace.Space :=
  propLogic37 _ _ _ _ fact121 fact146 fact147 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.MeasureAlgebraStoneSpace.Space)))
theorem fact149 : Cardinal.mk TopologyByExample.OmegaOne ≤ Cardinal.continuum := TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.omegaOne
theorem fact150 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact151 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact152 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h240 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h239 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact151 h240
    exact h239
theorem fact153 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact154 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact155 : ¬(Countable TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact156 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact157 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact156 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact158 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact159 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact160 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact161 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h253 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h252 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact151 h253
    exact h252
theorem fact162 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact163 : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact164 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact163 fact160 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact165 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOne) :=
  propLogic24 _ _ _ fact161 fact164 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact166 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact167 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h263 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h262 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic30 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact151 fact157 h263
    exact h262
theorem fact168 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic7 _ _ _ fact167 fact166 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact169 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact170 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact157 fact150 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact171 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact157 fact150 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact172 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact173 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact174 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic45 _ _ _ fact172 fact173 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact175 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact176 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOne :=
  propLogic30 _ _ _ fact162 fact149 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact177 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic37 _ _ _ _ fact161 fact174 fact175 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact178 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact179 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact180 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact181 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact182 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact183 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic38 _ _ _ _ fact180 fact181 fact182 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition184 : Nonempty (ℕ → Bool) := by
  have h288 : Nonempty (ℕ → Bool) := inferInstance
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition185 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h290 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h290
theorem fact186 : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h289 : Nonempty (ℕ → Bool) := condition184
  have _h291 : Nonempty TopologyByExample.FortTwoToC.Space := condition185
  propLogic76 _ _ _ fact183 («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact187 : Finite Bool :=
  have h297 : Finite Bool := inferInstance
  let : Finite Bool := h297
  (by
    let X := Bool
    let h_finite := h297
    exact (inferInstance))
theorem fact188 : CompactSpace Bool :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact189 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ fact188 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact190 : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic50 _ _ _ fact189 fact180 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact191 : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact180 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact192 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact193 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact194 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic67 _ _ _ _ _ fact180 fact181 fact192 fact193 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact195 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact191 fact194 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact196 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact197 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact198 : T2Space Bool :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact199 : T1Space Bool :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact200 : T1Space (ℕ → Bool) :=
  propLogic51 _ _ fact199 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact201 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact202 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact203 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact204 : FirstCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ fact203 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact205 : ¬(Subsingleton Bool) :=
  have h327 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h327
  (by
    let X := Bool
    let h_nontrivial := h327
    exact (not_subsingleton X))
theorem fact206 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic52 _ _ fact205 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact207 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic53 _ _ _ _ _ _ _ _ _ fact195 fact200 fact204 fact206 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact208 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ fact198 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact209 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ fact202 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact210 : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem fact211 : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem fact212 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact213 : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact214 : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact215 : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic55 _ _ _ _ _ _ _ fact189 fact208 fact211 fact214 («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact216 : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic26 _ _ fact215 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact217 : TopologyByExample.EberleinCompactSpace Bool :=
  propLogic20 _ _ _ fact188 fact197 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem fact218 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact219 : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem fact220 : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic50 _ _ _ fact219 fact179 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact221 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact222 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact180 fact221 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact223 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic56 _ _ _ fact178 fact222 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact224 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h363 : Nonempty (ℕ → Bool) := condition184
  propLogic15 _ _ fact223 («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact225 : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h366 : Nonempty (ℕ → Bool) := condition184
  propLogic15 _ _ fact194 («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact226 : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact227 : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic50 _ _ _ fact208 fact181 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact228 : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic8 _ _ _ fact227 fact207 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact229 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact179 fact222 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact230 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact231 : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h379 : Nonempty (ℕ → Bool) := condition184
  have _h380 : Nonempty TopologyByExample.FortTwoToC.Space := condition185
  propLogic57 _ _ _ fact230 («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact232 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h384 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h383 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) fact179 fact222 h384
  exact h383
theorem fact233 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h385 : Nonempty (ℕ → Bool) := condition184
  have _h386 : Nonempty TopologyByExample.FortTwoToC.Space := condition185
  propLogic59 _ _ _ _ _ fact180 fact232 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact234 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h389 : Nonempty (ℕ → Bool) := condition184
  propLogic15 _ _ fact195 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact235 : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem fact236 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic52 _ _ fact205 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact237 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h396 : Nonempty (ℕ → Bool) := condition184
  have _h397 : Nonempty TopologyByExample.FortTwoToC.Space := condition185
  propLogic60 _ _ _ fact236 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact238 : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h400 : Nonempty (ℕ → Bool) := condition184
  propLogic15 _ _ fact229 («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact239 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic61 _ _ _ _ _ _ _ _ _ fact189 fact208 fact204 fact213 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact240 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact241 : SeqCompactSpace Bool :=
  propLogic45 _ _ _ fact188 fact240 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact242 : SeqCompactSpace (ℕ → Bool) :=
  propLogic51 _ _ fact241 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact243 : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic45 _ _ _ fact180 fact192 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact244 : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic50 _ _ _ fact242 fact243 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact245 : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h415 : Nonempty (ℕ → Bool) := condition184
  have _h416 : Nonempty TopologyByExample.FortTwoToC.Space := condition185
  propLogic76 _ _ _ fact182 («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact246 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact247 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic51 _ _ fact246 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact248 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem fact249 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact250 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic75 _ _ _ _ fact249 fact181 fact192 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact251 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic50 _ _ _ fact247 fact250 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact252 : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
theorem fact253 : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
theorem fact254 : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
theorem fact255 : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact256 : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
theorem fact257 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic20 _ _ _ fact254 fact256 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact258 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic40 _ _ fact257 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact259 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic3 _ _ fact253 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact260 : TotallySeparatedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic45 _ _ _ fact254 fact256 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact261 : TotallyDisconnectedSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact262 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact263 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
theorem fact264 : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic37 _ _ _ _ fact256 fact261 fact262 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact265 : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem fact266 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem fact267 : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact268 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact269 : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact270 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic34 _ _ _ fact268 fact269 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact271 : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem fact272 : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem fact273 : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact274 : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact273 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact275 : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic24 _ _ _ fact271 fact274 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact276 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic21 _ _ fact265 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact277 : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem fact278 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact279 : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact280 : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact281 : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact282 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact283 : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact284 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem fact285 : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact286 : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact287 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem fact288 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic16 _ _ _ fact280 fact285 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact289 : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic24 _ _ _ fact269 fact288 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact290 : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact273 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact291 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic6 _ _ _ _ _ fact267 fact269 fact290 fact276 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem fact292 : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic0 _ _ fact269 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact293 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic32 _ _ _ fact292 fact288 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem fact294 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact295 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact296 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h491 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h488 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogic9 (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) fact266 fact295 h491
  exact h488
theorem fact297 : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic11 _ _ _ fact283 fact272 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact298 : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic1 _ _ fact280 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact299 : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic30 _ _ _ fact281 fact283 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact300 : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic10 _ _ _ _ fact267 fact269 fact265 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
theorem fact301 : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic77 _ _ fact5 fact5 (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
theorem fact302 : CompactSpace (Circle × Circle) :=
  propLogic77 _ _ fact1 fact1 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact303 : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic77 _ _ fact11 fact11 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact304 : TopologicalSpace.SeparableSpace (Circle × Circle) :=
  propLogic77 _ _ fact17 fact17 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (Circle)))
theorem fact305 : ∀ S : Set (Set (Circle × Circle)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (Circle × Circle)))
theorem fact306 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic78 _ _ _ _ fact1 fact3 fact21 fact21 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition307 : Nonempty Circle := by
  have h513 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h513
theorem fact308 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h514 : Nonempty Circle := condition307
  propLogic79 _ _ fact13 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
theorem fact309 : TopologyByExample.DyadicSpace (Circle × Circle) :=
  propLogic77 _ _ fact23 fact23 (fun _ _ ↦ «conditional_rule.product-dyadic.forward» (X := (Circle)) (Y := (Circle)))
theorem fact310 : TopologyByExample.EberleinCompactSpace (Circle × Circle) :=
  propLogic77 _ _ fact10 fact10 (fun _ _ ↦ «conditional_rule.product-eberlein-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact311 : ¬(ExtremallyDisconnected (Circle × Circle)) :=
  have _h521 : Nonempty Circle := condition307
  propLogic79 _ _ fact27 («conditional_rule.product-extremally-disconnected-first-factor» (X := (Circle)) (Y := (Circle)))
theorem fact312 : ¬(TopologyByExample.FSpace (Circle × Circle)) :=
  have _h524 : Nonempty Circle := condition307
  have _h525 : Nonempty Circle := condition307
  propLogic80 _ _ fact30 («conditional_rule.product-f-space-factors» (X := (Circle)) (Y := (Circle)))
theorem fact313 : FirstCountableTopology (Circle × Circle) :=
  propLogic77 _ _ fact4 fact4 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact314 : TopologyByExample.HasNontrivialConvergentSequence (Circle × Circle) :=
  have _h530 : Nonempty Circle := condition307
  have _h531 : Nonempty Circle := condition307
  propLogic81 _ _ fact29 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (Circle)) (Y := (Circle)))
theorem fact315 : SequentialSpace (Circle × Circle) :=
  propLogic82 _ _ _ _ _ fact1 fact3 fact4 fact20 («conditional_rule.product-sequential-compact-t2-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact316 : SeqCompactSpace (Circle × Circle) :=
  propLogic77 _ _ fact38 fact38 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (Circle)))
theorem fact317 : T1Space (Circle × Circle) :=
  propLogic77 _ _ fact39 fact39 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact318 : T2Space (Circle × Circle) :=
  propLogic77 _ _ fact3 fact3 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact319 : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic77 _ _ fact40 fact40 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
theorem fact320 : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h544 : Nonempty Circle := condition307
  have _h545 : Nonempty Circle := condition307
  propLogic83 _ _ fact41 («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
