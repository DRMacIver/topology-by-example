/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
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
public import TopologyByExample.Theorems.KCSquare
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
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.PSpaces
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
public import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact2 : ¬(TopologyByExample.AnticompactSpace Circle) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (Circle)))
theorem fact3 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact4 : SequentialSpace Circle :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem fact5 : TopologyByExample.CountablyTightSpace Circle :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem fact6 : CountablyCompactSpace Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact7 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact8 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact9 : T2Space Circle :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact10 : TopologyByExample.KCSpace Circle :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact11 : LocallyCompactSpace Circle :=
  propLogic3 _ _ _ fact3 fact0 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact12 : T1Space Circle :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition13 : Nonempty Circle := by
  have h18 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h18
theorem fact14 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h19 : Nonempty Circle := condition13
  propLogic4 _ _ fact7 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact15 : TopologyByExample.UniqueSequentialLimitsSpace Circle :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle)))
theorem fact16 : Finite Bool :=
  have h25 : Finite Bool := inferInstance
  let : Finite Bool := h25
  (by
    let X := Bool
    let h_finite := h25
    exact (inferInstance))
theorem fact17 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact18 : CompactSpace Bool :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact19 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact20 : TopologyByExample.CWComplexSpace Bool :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem fact21 : SequentialSpace Bool :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem fact22 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact23 : CountablyCompactSpace Bool :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact24 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact25 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact26 : FirstCountableTopology Bool :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact27 : FrechetUrysohnSpace Bool :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact28 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact29 : T2Space TopologyByExample.MisraE0 := inferInstance
theorem fact30 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
theorem fact31 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic2 _ _ fact30 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
theorem fact32 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem fact33 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem fact34 : TopologyByExample.KCSquare TopologyByExample.MisraE0 :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.MisraE0)))
theorem fact35 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
theorem fact36 : T1Space TopologyByExample.MisraE0 :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem fact37 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MisraE0 :=
  propLogic6 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact38 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.MisraE0 :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.MisraE0)))
theorem fact39 : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.anticompactSpace
theorem fact40 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum
theorem fact41 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityContinuum
theorem fact42 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) :=
  propLogic7 _ _ _ fact40 fact41 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.NovakSpace.Carrier)) (h1 := h1) (h2 := h2))
theorem fact43 : TopologyByExample.CoherentSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact44 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact45 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact46 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact47 : ∀ S : Set (Set TopologyByExample.NovakSpace.Carrier), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact48 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countablyTightSpace
theorem fact49 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact50 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact51 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact52 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ _ _ fact51 fact47 fact42 (fun _ h2 _ ↦ «conditional_rule.first-countable-ccc-hausdorff-cardinality» (X := (TopologyByExample.NovakSpace.Carrier)) (h2 := h2))
theorem fact53 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact48 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact54 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact55 : TopologyByExample.KCSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact56 : TopologyByExample.KCSquare TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact57 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact58 : ¬(LocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact59 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic6 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact60 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact61 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact62 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact63 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h89 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h88 : T2Space TopologyByExample.OmegaOne := propLogic1 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact62 h89
    exact h88
theorem fact64 : T1Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact65 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact66 : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact67 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem fact68 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
theorem fact69 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact66 fact68 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact70 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact64 fact69 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact71 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact72 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact73 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact72 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact74 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact64 fact69 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact75 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact76 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact77 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact63 fact76 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact78 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact77 fact76 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact79 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact80 : T1Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact81 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic14 _ _ fact80 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact82 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact83 : ¬(TopologyByExample.AnticompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic11 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact84 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic15 _ _ _ _ _ _ _ _ _ _ fact79 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact85 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact86 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact87 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact88 : TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic14 _ _ fact87 («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact89 : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact90 : CountablyCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact91 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact92 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensFort) :=
  propLogic17 _ _ _ fact86 fact91 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact93 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.ArensFort)))
theorem fact94 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic18 _ _ fact93 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact95 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact91 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact96 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact97 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic19 _ _ fact96 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact98 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic19 _ _ fact95 («conditional_rule.one-point-compactification-frechet-urysohn-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact99 : ¬(TopologyByExample.KCSquare (OnePoint TopologyByExample.ArensFort)) :=
  propLogic9 _ _ fact82 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact100 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact101 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact102 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact103 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic20 _ _ _ _ fact100 fact80 fact102 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact104 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact105 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic21 _ _ _ _ _ _ _ _ _ _ fact104 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact106 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact107 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic14 _ _ fact106 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.ArensFort)))
theorem fact108 : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic19 _ _ fact91 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact109 : SeqCompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic22 _ _ _ fact85 fact107 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact110 : ¬(TopologyByExample.SequentiallyDiscreteSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic10 _ _ _ fact109 fact94 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact111 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic23 _ _ _ fact103 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact112 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact113 : TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic24 _ _ fact112 («conditional_rule.one-point-compactification-kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensFort)))
theorem fact114 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact115 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact114 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact116 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact117 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition118 : Nonempty ℝ := by
  have h170 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h170
theorem fact119 : ¬(Subsingleton ℝ) :=
  have _h171 : Nonempty ℝ := condition118
  propLogic9 _ _ fact117 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact120 : ¬(Countable ℝ) :=
  propLogic25 _ _ _ fact116 fact119 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact121 : ¬(TopologyByExample.AnticompactSpace ℝ) :=
  propLogic11 _ _ _ fact115 fact120 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (ℝ)))
theorem fact122 : ¬(TopologyByExample.AnticompactSpace (ℝ × ℝ)) :=
  have _h175 : Nonempty ℝ := condition118
  have _h176 : Nonempty ℝ := condition118
  propLogic26 _ _ fact121 («conditional_rule.product-anticompact» (X := (ℝ)) (Y := (ℝ)))
theorem fact123 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact124 : T2Space ℝ :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact125 : T2Space (ℝ × ℝ) :=
  propLogic27 _ _ fact124 fact124 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact126 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact127 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact128 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact129 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h187 : Nonempty ℝ := condition118
  have _h188 : Nonempty ℝ := condition118
  propLogic26 _ _ fact128 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact130 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact131 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact132 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact133 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic28 _ _ _ fact132 fact131 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact134 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact135 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact136 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic29 _ _ _ fact135 fact128 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact137 : ¬(CountablyCompactSpace ℝ) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact138 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h203 : Nonempty ℝ := condition118
  propLogic30 _ _ fact137 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact139 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact140 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact141 : LocallyCompactSpace ℝ :=
  propLogic22 _ _ _ fact140 fact130 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact142 : TopologyByExample.CWComplexSpace (ℝ × ℝ) :=
  propLogic31 _ _ _ fact123 fact123 fact141 («conditional_rule.product-cw-complex-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact143 : FirstCountableTopology ℝ :=
  propLogic2 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact144 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic27 _ _ fact143 fact143 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact145 : FrechetUrysohnSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℝ × ℝ)))
theorem fact146 : TopologyByExample.KCSquare (ℝ × ℝ) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℝ × ℝ)))
theorem fact147 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic27 _ _ fact141 fact141 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact148 : SequentialSpace (ℝ × ℝ) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (ℝ × ℝ)))
theorem fact149 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic32 _ _ _ fact139 fact119 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact150 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h227 : Nonempty ℝ := condition118
  have _h228 : Nonempty ℝ := condition118
  propLogic26 _ _ fact149 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact151 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic5 _ _ fact150 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
theorem fact152 : T1Space ℝ :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact153 : T1Space (ℝ × ℝ) :=
  propLogic27 _ _ fact152 fact152 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact154 : TopologyByExample.KCSpace ℝ :=
  propLogic2 _ _ fact124 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact155 : TopologyByExample.UniqueSequentialLimitsSpace ℝ :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ)))
theorem fact156 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic27 _ _ fact155 fact155 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact157 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact158 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact159 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact160 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic9 _ _ fact159 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
theorem fact161 : ¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ)) :=
  propLogic11 _ _ _ fact158 fact160 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact162 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact163 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic7 _ _ _ fact159 fact162 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact164 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact165 : TopologyByExample.KCSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Ultrafilter ℕ)))
theorem fact166 : TopologyByExample.CoherentSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Ultrafilter ℕ)))
theorem fact167 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact168 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
theorem fact169 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic9 _ _ fact160 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact170 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic33 _ _ _ _ _ fact168 fact157 fact164 fact169 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
theorem fact171 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic34 _ _ fact170 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
theorem fact172 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact173 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact174 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic5 _ _ fact173 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact175 : T1Space (Ultrafilter ℕ) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact176 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic35 _ _ _ _ fact157 fact175 fact163 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact177 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic6 _ _ _ fact167 fact164 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact178 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic29 _ _ _ fact177 fact174 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact179 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
theorem fact180 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact181 : RegularSpace (Ultrafilter ℕ) :=
  propLogic13 _ _ _ fact164 fact180 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact182 : LocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic13 _ _ _ fact181 fact180 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact183 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact184 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic25 _ _ _ fact172 fact183 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact185 : TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Ultrafilter ℕ)))
theorem fact186 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact187 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact186 fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact188 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact189 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact187 fact188 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact190 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact191 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact192 : FrechetUrysohnSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact193 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact194 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact195 : TopologyByExample.CountablyTightSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact194 fact22 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact196 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact197 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact198 : TopologyByExample.CountablyTightSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact195 fact197 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact199 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact200 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact199 fact23 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact201 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic1 _ _ fact188 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact202 : CountablyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact200 fact201 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact203 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact204 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact205 : ¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact204 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact206 : ¬(FrechetUrysohnSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact203 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact207 : SequentialSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic36 _ _ _ fact193 fact21 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact208 : SequentialSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact207 fact196 («conditional_rule.sum-sequential» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact209 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h328 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h328
  have h329 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h328
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h329
  have h330 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h328
    let h_nontrivial := h329
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h330
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h328
    let h_nontrivial := h329
    let h_nonempty := h330
    exact (inferInstance))
theorem fact210 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ fact209 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact211 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ fact190 fact210 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact212 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic40 _ _ _ fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact213 : ¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic41 _ _ _ fact212 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact214 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact215 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact214 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact216 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact217 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact218 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact219 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact220 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact221 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact222 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact223 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact224 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic9 _ _ fact214 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact225 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic9 _ _ fact224 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact226 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact227 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact228 : SequentialSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact229 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic9 _ _ fact216 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact230 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic32 _ _ _ fact227 fact229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact231 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact230 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact232 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact233 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact227 fact216 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact234 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic39 _ _ _ fact222 fact233 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem fact235 : ¬(TopologyByExample.AnticompactSpace (Circle × Circle)) :=
  have _h364 : Nonempty Circle := condition13
  have _h365 : Nonempty Circle := condition13
  propLogic26 _ _ fact2 («conditional_rule.product-anticompact» (X := (Circle)) (Y := (Circle)))
theorem fact236 : T2Space (Circle × Circle) :=
  propLogic27 _ _ fact9 fact9 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact237 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact238 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic2 _ _ fact237 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact239 : CompactSpace (Circle × Circle) :=
  propLogic27 _ _ fact0 fact0 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact240 : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic42 _ _ _ _ fact0 fact9 fact5 fact5 («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem fact241 : CountablyCompactSpace (Circle × Circle) :=
  propLogic43 _ _ _ fact0 fact6 («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
theorem fact242 : TopologyByExample.KCSquare (Circle × Circle) :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Circle × Circle)))
theorem fact243 : LocallyCompactSpace (Circle × Circle) :=
  propLogic27 _ _ fact11 fact11 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
theorem fact244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h385 : Nonempty Circle := condition13
  have _h386 : Nonempty Circle := condition13
  propLogic26 _ _ fact14 («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
theorem fact245 : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
theorem fact246 : T1Space (Circle × Circle) :=
  propLogic27 _ _ fact12 fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact247 : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic27 _ _ fact15 fact15 (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (Circle)) (Y := (Circle)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
