/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
public import TopologyByExample.Theorems.DispersionPoint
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.SpecializationPairs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact1 : ¬(Subsingleton Bool) :=
  have h7 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h7
  (by
    let X := Bool
    let h_nontrivial := h7
    exact (not_subsingleton X))
theorem fact2 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact3 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact4 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic2 _ _ _ fact3 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact5 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact6 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact7 : T2Space Bool :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact8 : T1Space Bool :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact9 : T1Space (ℕ → Bool) :=
  propLogic6 _ _ fact8 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact10 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact11 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic7 _ _ _ fact10 fact5 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact12 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact13 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact14 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic6 _ _ fact13 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact15 : BaireSpace (ℕ → Bool) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact16 : T2Space (ℕ → Bool) :=
  propLogic6 _ _ fact7 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact17 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact18 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact19 : Finite Bool :=
  have h41 : Finite Bool := inferInstance
  let : Finite Bool := h41
  (by
    let X := Bool
    let h_finite := h41
    exact (inferInstance))
theorem fact20 : CompactSpace Bool :=
  propLogic5 _ _ fact19 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact21 : CompactSpace (ℕ → Bool) :=
  propLogic6 _ _ fact20 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact22 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact23 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic6 _ _ fact22 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact24 : RegularSpace Bool :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact25 : RegularSpace (ℕ → Bool) :=
  propLogic6 _ _ fact24 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact26 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic8 _ _ fact20 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact27 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic9 _ _ _ fact25 fact26 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact28 : PrespectralSpace (ℕ → Bool) :=
  propLogic10 _ _ _ fact23 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact29 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact30 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact31 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic5 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact32 : ¬(Finite (ℕ → Bool)) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact33 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact34 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact35 : FirstCountableTopology Bool :=
  propLogic5 _ _ fact34 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact36 : FirstCountableTopology (ℕ → Bool) :=
  propLogic6 _ _ fact35 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact37 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact38 : T0Space Bool :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact39 : T0Space (ℕ → Bool) :=
  propLogic6 _ _ fact38 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact40 : SecondCountableTopology (ℕ → Bool) :=
  propLogic6 _ _ fact34 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic11 _ _ _ _ fact39 fact40 fact30 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic7 _ _ _ fact10 fact5 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact43 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → Bool)))
theorem fact44 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
theorem fact45 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact46 : T2Space Circle :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact47 : T1Space Circle :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact48 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact49 : ¬(DiscreteTopology Circle) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact50 : ¬(AlexandrovDiscrete Circle) :=
  propLogic12 _ _ _ fact47 fact49 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact51 : TopologyByExample.KCSpace Circle :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact52 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact53 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic13 _ _ _ _ _ fact52 fact46 fact45 fact48 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact54 : ¬(PrespectralSpace Circle) :=
  propLogic0 _ _ _ fact51 fact53 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact55 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact56 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact57 : RegularSpace Circle :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact58 : BaireSpace Circle :=
  propLogic9 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact59 : TopologyByExample.TDSpace Circle :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact60 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic7 _ _ _ fact59 fact50 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact61 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact62 : LocallyCompactSpace Circle :=
  propLogic14 _ _ _ fact61 fact52 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact63 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact64 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact65 : ¬(Countable Circle) :=
  propLogic15 _ _ _ fact49 fact64 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact66 : TopologyByExample.DSpace Circle :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact67 : FirstCountableTopology Circle :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact68 : TopologicalSpace.SeparableSpace Circle :=
  propLogic14 _ _ _ fact61 fact52 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact69 : T0Space Circle :=
  propLogic14 _ _ _ fact68 fact64 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact70 : SecondCountableTopology Circle :=
  propLogic16 _ _ _ fact45 fact68 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact71 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic11 _ _ _ _ fact69 fact70 fact65 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact72 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic7 _ _ _ fact59 fact50 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact73 : TopologyByExample.SoberSpace Circle :=
  propLogic5 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact74 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact75 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact76 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h138 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h138
  have h139 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h138
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h139
  have h140 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h138
    let h_nontrivial := h139
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h140
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h138
    let h_nontrivial := h139
    let h_nonempty := h140
    exact (inferInstance))
theorem fact77 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact78 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact79 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact78 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact80 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact81 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact82 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact83 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact84 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact85 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact86 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact87 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ _ fact84 fact86 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact88 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact89 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact90 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h164 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h164
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h164
    exact (not_countable))
theorem fact91 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact92 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ fact76 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact93 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact94 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic19 _ _ _ fact75 fact92 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact95 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact96 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact97 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact80 fact91 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact98 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact78 fact90 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact99 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact80 fact91 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact100 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact101 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact100 fact75 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact102 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ _ _ fact81 fact78 fact93 fact90 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact103 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact104 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact105 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact106 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact107 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact108 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact105 fact107 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact109 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact110 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact111 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact112 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact113 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact114 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact115 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact114 fact105 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact116 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact117 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact118 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact119 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact117 fact118 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact120 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic24 _ _ _ _ fact113 fact116 fact119 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact121 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact122 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ _ _ fact120 fact121 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact123 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact109 fact105 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact124 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact125 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact126 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact127 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ _ _ fact115 fact118 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact128 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact129 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact130 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact131 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ _ fact130 fact110 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact132 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact133 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact134 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact109 fact105 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact135 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact134 fact107 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact136 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact137 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact138 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact138 fact108 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact140 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact141 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact142 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact105 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact143 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact144 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact145 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ _ _ fact142 fact144 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact146 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact147 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact148 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact149 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact150 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact151 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact152 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact153 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact154 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact155 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact156 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact157 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact158 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact159 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact160 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact161 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact162 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact163 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact164 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact165 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact166 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact167 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact168 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact169 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact170 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic27 _ _ _ fact166 fact169 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact171 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact172 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact173 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact174 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact175 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact176 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact177 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact178 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact175 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact179 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact180 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact181 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact182 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact183 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact184 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact185 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic7 _ _ _ fact175 fact183 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact186 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact187 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic20 _ _ _ fact181 fact184 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact188 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact189 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic28 _ _ _ fact188 fact182 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact190 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact191 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic22 _ _ _ fact188 fact171 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact192 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact193 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact194 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact195 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic27 _ _ _ fact188 fact194 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact196 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact197 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact198 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact199 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact200 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact201 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact202 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact203 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact204 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact205 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact206 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact207 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact208 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact209 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact199 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact210 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic20 _ _ _ fact204 fact207 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact211 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic20 _ _ _ fact198 fact205 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact212 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact213 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic22 _ _ _ fact212 fact196 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact214 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact215 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact216 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact215 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact217 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact218 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic27 _ _ _ fact212 fact216 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact219 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h353 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h353
  (by
    let X := ℕ
    let h_infinite := h353
    exact (inferInstance))
theorem fact220 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h355 : Countable ℕ := inferInstance
  let : Countable ℕ := h355
  have h356 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h356
  (by
    let X := ℕ
    let h_countable := h355
    let h_infinite := h356
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact221 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic29 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact222 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact223 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact222 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact224 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact225 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact226 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact227 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact228 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic26 _ _ _ fact225 fact227 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact229 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact230 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact229 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact231 : Countable (CofiniteTopology ℕ) :=
  have h375 : Countable ℕ := inferInstance
  let : Countable ℕ := h375
  (by
    let X := ℕ
    let h_countable := h375
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact232 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h377 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h377
  (by
    let X := ℕ
    let h_infinite := h377
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact233 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic31 _ _ _ _ fact231 fact224 fact232 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition234 : Nonempty (CofiniteTopology ℕ) := by
  have h380 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h380
  have h379 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h380
    exact (inferInstance))
  exact h379
theorem fact235 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h381 : Nonempty (CofiniteTopology ℕ) := condition234
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact236 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact235 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact237 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact228 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact238 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact239 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact240 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact239 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact241 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact238 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact242 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact241 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact243 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact244 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact245 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact244 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact246 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact231 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact247 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact225 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact248 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact249 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact250 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact251 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact250 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact252 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h413 : Countable ℕ := inferInstance
  let : Countable ℕ := h413
  (by
    let X := ℕ
    let h_countable := h413
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact253 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact252 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact254 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact253 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact255 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h417 : Nonempty (CofiniteTopology ℕ) := condition234
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact256 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact243 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact257 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ _ fact257 fact222 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact258 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact260 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact252 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact261 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact227 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact262 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact257 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact263 : T0Space (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact224 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact264 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact263 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact265 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h438 : Nonempty (CofiniteTopology ℕ) := condition234
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact266 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h441 : Nonempty (CofiniteTopology ℕ) := condition234
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic30 _ _ fact226 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact268 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h446 : Nonempty (CofiniteTopology ℕ) := condition234
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact269 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact122 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact270 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact129 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact271 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact131 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact272 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact114 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact273 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact132 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact274 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact136 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact275 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact110 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact276 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic35 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact277 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact278 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact140 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact279 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic33 _ _ fact141 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact280 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact138 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact281 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact142 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact282 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic36 _ _ _ _ fact272 fact276 fact277 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact283 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ fact130 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact284 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact285 : T2Space ℝ :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact286 : T1Space ℝ :=
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact287 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact288 : PreconnectedSpace ℝ :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact289 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition290 : Nonempty ℝ := by
  have h488 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h488
theorem fact291 : ¬(Subsingleton ℝ) :=
  have _h489 : Nonempty ℝ := condition290
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact292 : ¬(DiscreteTopology ℝ) :=
  propLogic37 _ _ _ fact288 fact291 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact293 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic12 _ _ _ fact286 fact292 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact294 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h493 : Nonempty ℝ := condition290
  have _h494 : Nonempty ℝ := condition290
  propLogic38 _ _ fact293 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact295 : TopologyByExample.KCSpace ℝ :=
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact296 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact297 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact298 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic19 _ _ _ fact288 fact297 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact299 : ¬(PrespectralSpace ℝ) :=
  propLogic0 _ _ _ fact295 fact298 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact300 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact301 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h507 : Nonempty ℝ := condition290
  have _h508 : Nonempty ℝ := condition290
  propLogic38 _ _ fact300 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact302 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact303 : BaireSpace ℝ :=
  propLogic5 _ _ fact302 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact304 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact305 : LocallyCompactSpace ℝ :=
  propLogic20 _ _ _ fact288 fact304 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact306 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact307 : BaireSpace (ℝ × ℝ) :=
  have _h517 : Nonempty ℝ := condition290
  have _h518 : Nonempty ℝ := condition290
  propLogic39 _ _ _ _ _ fact303 fact305 fact306 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact308 : TopologyByExample.TDSpace ℝ :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact309 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic7 _ _ _ fact308 fact293 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact310 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h525 : Nonempty ℝ := condition290
  have _h526 : Nonempty ℝ := condition290
  propLogic38 _ _ fact309 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact311 : T2Space (ℝ × ℝ) :=
  propLogic40 _ _ fact285 fact285 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact312 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic5 _ _ fact311 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact313 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic5 _ _ fact312 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact314 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h535 : Nonempty ℝ := condition290
  have _h536 : Nonempty ℝ := condition290
  propLogic38 _ _ fact296 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact315 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h539 : Nonempty ℝ := condition290
  have _h540 : Nonempty ℝ := condition290
  propLogic38 _ _ fact299 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact316 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic5 _ _ fact305 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact317 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact316 fact316 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact318 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact319 : ¬(Countable ℝ) :=
  propLogic37 _ _ _ fact318 fact291 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact320 : ¬(Countable (ℝ × ℝ)) :=
  have _h549 : Nonempty ℝ := condition290
  have _h550 : Nonempty ℝ := condition290
  propLogic38 _ _ fact319 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact321 : TopologyByExample.DSpace ℝ :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact322 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact321 fact321 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact323 : ¬(Finite ℝ) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact324 : ¬(Finite (ℝ × ℝ)) :=
  have _h559 : Nonempty ℝ := condition290
  have _h560 : Nonempty ℝ := condition290
  propLogic38 _ _ fact323 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact325 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact326 : FirstCountableTopology ℝ :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact327 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic40 _ _ fact326 fact326 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact328 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact305 fact305 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact329 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact330 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h573 : Nonempty ℝ := condition290
  have _h574 : Nonempty ℝ := condition290
  propLogic38 _ _ fact329 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact331 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic7 _ _ _ fact308 fact293 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h579 : Nonempty ℝ := condition290
  have _h580 : Nonempty ℝ := condition290
  propLogic41 _ _ _ fact331 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact333 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic40 _ _ fact325 fact325 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact334 : TopologyByExample.SoberSpace ℝ :=
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact335 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact334 fact334 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact336 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic40 _ _ fact308 fact308 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact337 : T0Space ℝ :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact338 : T0Space (ℝ × ℝ) :=
  propLogic40 _ _ fact337 fact337 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact339 : T1Space (ℝ × ℝ) :=
  propLogic40 _ _ fact286 fact286 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact340 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact341 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h599 : Nonempty ℝ := condition290
  have _h600 : Nonempty ℝ := condition290
  propLogic38 _ _ fact298 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact342 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition343 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h603 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h605
theorem fact345 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h604 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h606 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic42 _ _ _ _ _ _ _ fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact346 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact347 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h609 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h610 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic43 _ _ _ _ _ fact346 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact348 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact349 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact350 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact348 fact349 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact351 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact352 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact353 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact349 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact354 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact353 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact355 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact352 fact354 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact356 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact357 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact358 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact359 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact360 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact357 fact359 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact361 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact362 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h631 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic44 _ _ fact361 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact363 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact364 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact365 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h636 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h637 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic45 _ _ _ fact364 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact366 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact351 fact353 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact367 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact368 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h644 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h645 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic46 _ _ _ fact367 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact369 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact370 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact371 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact369 fact370 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact372 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact356 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact373 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact374 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact372 fact373 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact375 : T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic9 _ _ _ fact356 fact358 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact376 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact377 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact378 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact379 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact380 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic36 _ _ _ _ fact377 fact378 fact379 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact381 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h668 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h669 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic46 _ _ _ fact380 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact382 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h672 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h673 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic47 _ _ _ _ _ fact363 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact383 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact384 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic27 _ _ _ fact372 fact383 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact385 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h680 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h681 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic46 _ _ _ fact384 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact386 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact387 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact388 : TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact387 fact197 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact389 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h690 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h691 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h690
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h690
    let h_countable_bounded := h691
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition390 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h693 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h694 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h693
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h694
  have h692 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h693
    let h_nonempty := h694
    exact (inferInstance))
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition391 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h696 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h696
theorem fact392 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h695 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h697 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic48 _ _ _ _ _ _ _ fact389 fact202 fact217 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact393 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact394 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact393 fact198 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact395 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h704 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h705 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic43 _ _ _ _ _ fact199 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact396 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h709 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h709
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact397 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact396 fact200 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact398 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact399 : PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact398 fact201 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact400 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact401 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact400 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact402 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact401 fact203 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact403 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact404 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h725 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h725
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h725
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact405 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic49 _ _ _ _ fact403 fact386 fact404 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact406 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact405 fact204 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact407 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact408 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h729 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact407 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact409 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact410 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact409 fact207 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact411 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ fact403 fact407 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact412 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact413 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h741 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic45 _ _ _ fact412 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact414 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact400 fact202 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact415 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact416 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h747 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic47 _ _ _ _ _ fact415 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact417 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact404 fact210 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact418 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact419 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h755 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h756 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact418 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact420 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic22 _ _ _ fact403 fact386 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact421 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact420 fact213 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact422 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact403 fact212 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact423 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact407 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact424 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h767 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h768 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact423 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact425 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact426 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h773 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact425 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact427 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h777 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic47 _ _ _ _ _ fact411 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact428 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact429 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact428 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact431 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact430 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact432 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact429 fact431 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact433 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact432 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact434 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact435 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h792 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition390
  have _h793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact434 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact436 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact437 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact436 fact171 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact438 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact439 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact438 fact172 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition440 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h804 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h805 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h804
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h805
  have h803 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h804
    let h_nonempty := h805
    exact (inferInstance))
  exact h803
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition441 : Nonempty TopologyByExample.NatUpperSpace := by
  have h807 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h807
theorem fact442 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h806 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h808 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic50 _ _ _ _ _ _ _ fact173 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact443 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact438 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact444 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact443 fact174 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact445 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact446 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact445 fact175 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact447 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic5 _ _ fact446 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
theorem fact448 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h820 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h820
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact449 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact448 fact177 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact450 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact445 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact451 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact450 fact178 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact452 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact453 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact452 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact454 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact453 fact180 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact455 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h835 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h835
  have h836 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h835
    let h_countable_bounded := h836
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact456 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact457 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h838 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h839 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact456 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact458 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact459 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h842 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h843 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact458 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact460 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact461 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact460 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact462 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h848 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h849 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact461 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact463 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact436 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact464 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact463 fact184 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact465 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic28 _ _ _ fact465 fact458 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact467 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact468 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h861 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h862 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic45 _ _ _ fact467 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact469 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact452 fact179 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact470 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h867 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h868 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic47 _ _ _ _ _ fact460 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact471 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact455 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact472 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h873 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic44 _ _ fact471 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact473 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact474 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h878 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h879 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact473 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact475 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic22 _ _ _ fact465 fact436 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact476 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact475 fact191 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact477 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact465 fact188 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact478 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact479 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h890 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h891 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact478 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact480 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact481 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h896 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h897 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact480 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact482 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h900 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h901 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic47 _ _ _ _ _ fact466 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact483 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact484 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact483 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact485 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact484 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact486 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact471 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact487 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ _ fact485 fact486 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact488 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact487 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact489 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h915 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition440
  have _h916 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact488 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition490 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h920 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h920
theorem fact491 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h919 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h921 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact222 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact492 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h924 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h925 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact229 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact493 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h928 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h929 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic42 _ _ _ _ _ _ _ fact235 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact494 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h932 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h933 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact228 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact495 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact496 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact238 fact495 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact497 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic5 _ _ fact496 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact498 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact499 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact495 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact500 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact501 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact502 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact503 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact241 fact502 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact504 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact505 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact504 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact506 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact505 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact507 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact244 fact506 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact508 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact509 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact231 fact508 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact510 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact511 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact225 fact510 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact512 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h961 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h962 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact250 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact513 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact508 fact504 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact514 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact513 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact515 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact253 fact514 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact516 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact517 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h973 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h974 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic45 _ _ _ fact516 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact518 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact243 fact505 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact519 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h979 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h980 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic47 _ _ _ _ _ fact258 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact520 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact252 fact513 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact521 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h985 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h986 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact227 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact522 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact523 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h989 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h990 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic51 _ _ _ fact522 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact524 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact525 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact263 fact524 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact526 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact527 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h997 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h998 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic51 _ _ _ fact526 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact528 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1002 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1002
  (by
    let X := ℕ
    let h_infinite := h1002
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact529 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1003 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h1004 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact528 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact530 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1007 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h1008 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic47 _ _ _ _ _ fact226 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact531 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact532 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1012 : Nonempty (CofiniteTopology ℕ) := condition234
  propLogic52 _ _ _ _ _ _ fact498 fact252 fact224 fact232 fact531 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact533 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1014 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h1015 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic46 _ _ _ fact532 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact534 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1020 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1021 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1020
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1021
  (by
    let X := ℝ
    let h_continuum := h1020
    let h_uncountable := h1021
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact535 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact534 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition536 : Nonempty (CofiniteTopology ℝ) := by
  have h1024 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1025 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1024
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1025
  have h1026 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1024
    let h_uncountable := h1025
    exact (inferInstance))
  let : Infinite ℝ := h1026
  have h1023 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1024
    let h_uncountable := h1025
    let h_infinite := h1026
    exact (inferInstance))
  exact h1023
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition537 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1028 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1028
theorem fact538 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1027 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1029 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact535 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact539 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact540 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact539 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact542 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact543 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic26 _ _ _ fact540 fact542 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact544 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact543 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact545 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1041 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1042 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact544 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact546 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact547 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact548 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact547 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact549 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact550 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact551 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact550 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact552 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have _h1051 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1052 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic48 _ _ _ _ _ _ _ fact546 fact549 fact551 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact553 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1055 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1056 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact543 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact554 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact555 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact554 fact547 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact556 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic5 _ _ fact555 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact557 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact558 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact547 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact559 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact557 fact558 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact560 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact554 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact561 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact560 fact548 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact562 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact560 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact563 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact562 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact564 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact549 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact565 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact563 fact564 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact566 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1082 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1083 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1082
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1083
  (by
    let X := ℝ
    let h_continuum := h1082
    let h_uncountable := h1083
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact567 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1085 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1086 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1085
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1086
  have h1087 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1085
    let h_uncountable := h1086
    exact (inferInstance))
  let : Infinite ℝ := h1087
  (by
    let X := ℝ
    let h_continuum := h1085
    let h_uncountable := h1086
    let h_infinite := h1087
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact568 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic53 _ _ _ _ fact539 fact566 fact567 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact569 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1089 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1090 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact568 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact570 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact571 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic9 _ _ _ fact570 fact551 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact572 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact540 fact571 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact573 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact574 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact573 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact575 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1101 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1102 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact574 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact576 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1105 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic44 _ _ fact534 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact577 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact578 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1110 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1111 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic45 _ _ _ fact577 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact579 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact562 fact549 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact580 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact539 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact581 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact580 fact535 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact582 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1120 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1121 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic47 _ _ _ _ _ fact581 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact583 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1124 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic44 _ _ fact573 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact584 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1127 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1128 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact542 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact585 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact586 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1131 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1132 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic51 _ _ _ fact585 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact587 : T0Space (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact539 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact588 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact587 fact570 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact589 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact585 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact590 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1141 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1142 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic51 _ _ _ fact589 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact591 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1146 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1147 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1146
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1147
  have h1148 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1146
    let h_uncountable := h1147
    exact (inferInstance))
  let : Infinite ℝ := h1148
  (by
    let X := ℝ
    let h_continuum := h1146
    let h_uncountable := h1147
    let h_infinite := h1148
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact592 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1149 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1150 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact591 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact593 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1153 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1154 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic47 _ _ _ _ _ fact541 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact594 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact591 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact595 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic27 _ _ _ fact587 fact594 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact596 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1161 : Nonempty (CofiniteTopology ℝ) := condition536
  have _h1162 : Nonempty TopologyByExample.SpecRealSpace := condition537
  propLogic46 _ _ _ fact595 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition597 : Nonempty ℕ := by
  have h1166 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1166
  have h1165 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1166
    exact (inferInstance))
  exact h1165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition598 : Nonempty (ℕ → Bool) := by
  have h1168 : Nonempty (ℕ → Bool) := inferInstance
  exact h1168
theorem fact599 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1167 : Nonempty ℕ := condition597
  have _h1169 : Nonempty (ℕ → Bool) := condition598
  propLogic51 _ _ _ fact5 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact600 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1172 : Nonempty ℕ := condition597
  have _h1173 : Nonempty (ℕ → Bool) := condition598
  propLogic51 _ _ _ fact12 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact601 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact602 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic5 _ _ fact601 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact603 : BaireSpace ℕ :=
  propLogic5 _ _ fact602 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact604 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h1181 : Nonempty ℕ := condition597
  have _h1182 : Nonempty (ℕ → Bool) := condition598
  propLogic48 _ _ _ _ _ _ _ fact603 fact27 fact44 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact605 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1185 : Nonempty ℕ := condition597
  have _h1186 : Nonempty (ℕ → Bool) := condition598
  propLogic51 _ _ _ fact11 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact606 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact607 : T2Space ℕ :=
  propLogic4 _ _ fact606 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact608 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact607 fact16 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact609 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic5 _ _ fact608 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
theorem fact610 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic5 _ _ fact609 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
theorem fact611 : ¬(Finite ℕ) :=
  have h1201 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1201
  (by
    let X := ℕ
    let h_infinite := h1201
    exact (Infinite.not_finite))
theorem fact612 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact601 fact611 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact613 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1203 : Nonempty ℕ := condition597
  have _h1204 : Nonempty (ℕ → Bool) := condition598
  propLogic46 _ _ _ fact612 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact614 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact615 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact616 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact617 : LocallyCompactSpace ℕ :=
  propLogic22 _ _ _ fact615 fact616 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact618 : PrespectralSpace ℕ :=
  propLogic10 _ _ _ fact614 fact617 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact619 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact618 fact28 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact620 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic5 _ _ fact617 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact621 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact620 fact29 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact622 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1221 : Nonempty ℕ := condition597
  have _h1222 : Nonempty (ℕ → Bool) := condition598
  propLogic51 _ _ _ fact30 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact623 : T1Space ℕ :=
  propLogic5 _ _ fact607 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact624 : TopologyByExample.DSpace ℕ :=
  propLogic5 _ _ fact623 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact625 : TopologyByExample.DSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact624 fact31 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact626 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact627 : FirstCountableTopology ℕ :=
  propLogic5 _ _ fact626 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact628 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact627 fact36 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact629 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact617 fact27 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact630 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1239 : Nonempty ℕ := condition597
  have _h1240 : Nonempty (ℕ → Bool) := condition598
  propLogic51 _ _ _ fact41 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact631 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h1243 : Nonempty ℕ := condition597
  have _h1244 : Nonempty (ℕ → Bool) := condition598
  propLogic54 _ _ _ _ _ fact42 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact632 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact626 fact40 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact633 : TopologyByExample.SoberSpace ℕ :=
  propLogic5 _ _ fact607 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact634 : TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact633 fact43 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact635 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact636 : T0Space ℕ :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact637 : AlexandrovDiscrete ℕ :=
  propLogic9 _ _ _ fact615 fact614 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact638 : TopologyByExample.TDSpace ℕ :=
  propLogic22 _ _ _ fact636 fact637 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact639 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact638 fact10 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact640 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact636 fact39 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact641 : TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
theorem fact642 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition643 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1269 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1269
theorem fact644 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1270 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1271 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact642 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact645 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact646 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact645 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact647 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1276 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact646 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact648 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1280 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1281 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic56 _ _ _ _ _ _ _ fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact649 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1284 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1285 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact645 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact650 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact651 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1288 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1289 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic57 _ _ _ _ _ fact650 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact652 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact653 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact654 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact655 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact654 fact348 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact656 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact657 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact656 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact658 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact657 fact352 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact659 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact660 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact659 fact378 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact661 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact662 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact661 fact357 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact663 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact664 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1308 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1309 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact663 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact665 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1312 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  propLogic44 _ _ fact361 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact666 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1315 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1316 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic58 _ _ _ fact364 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact667 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact656 fact351 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact668 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact650 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact669 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1323 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1324 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic59 _ _ _ fact668 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact670 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact671 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1327 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1328 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic60 _ _ _ _ _ fact670 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact672 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact673 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1333 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  propLogic44 _ _ fact672 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact674 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1336 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1337 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact367 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact675 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact676 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact675 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact677 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic22 _ _ _ fact676 fact652 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact678 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact677 fact369 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact679 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact676 fact372 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact680 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact681 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact682 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact681 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact683 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic36 _ _ _ _ fact659 fact680 fact682 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact684 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1352 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1353 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic59 _ _ _ fact683 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact685 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1356 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1357 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact380 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact686 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1360 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic60 _ _ _ _ _ fact363 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact687 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1364 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact384 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition688 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1368 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1368
theorem fact689 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1369 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1370 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact642 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact690 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1373 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1374 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact646 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact691 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1377 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1378 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic56 _ _ _ _ _ _ _ fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact692 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1381 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1382 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact645 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact693 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact694 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1385 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1386 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic57 _ _ _ _ _ fact693 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact695 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact696 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact695 fact377 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact697 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact698 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact697 fact348 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact699 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact700 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact699 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact701 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact700 fact352 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact702 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact703 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact704 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ _ fact702 fact703 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact705 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact704 fact378 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact706 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact707 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact708 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact707 fact357 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact709 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1407 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1408 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact663 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact710 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1411 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  propLogic44 _ _ fact361 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact711 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1414 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1415 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic58 _ _ _ fact364 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact712 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact699 fact351 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact713 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact693 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact714 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1422 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1423 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic59 _ _ _ fact713 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact715 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1426 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1427 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic60 _ _ _ _ _ fact670 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact716 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1430 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  propLogic44 _ _ fact672 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact717 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1433 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1434 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact367 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact718 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact719 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact718 fact369 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact720 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact706 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact721 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact720 fact372 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact722 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact706 fact356 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact723 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1447 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1448 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact380 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact724 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1451 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1452 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic60 _ _ _ _ _ fact363 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact725 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1455 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1456 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  propLogic55 _ _ _ fact384 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact726 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic17 _ _ _ fact524 fact522 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact727 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1461 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1462 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic55 _ _ _ fact726 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact728 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact729 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact730 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic12 _ _ _ fact706 fact729 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact731 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic7 _ _ _ fact718 fact730 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact732 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ fact731 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact733 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1473 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1474 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic59 _ _ _ fact732 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact734 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact703 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact735 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic20 _ _ _ fact504 fact510 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact736 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact735 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact737 : BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1483 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1484 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic61 _ _ _ _ _ _ _ fact734 fact505 fact736 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact738 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1487 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1488 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic59 _ _ _ fact731 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact739 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1491 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1492 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic57 _ _ _ _ _ fact693 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact740 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact697 fact502 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact741 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact700 fact506 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact742 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact704 fact508 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact743 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact707 fact510 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact744 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact702 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact745 : FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact744 fact514 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact746 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact699 fact505 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact747 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic7 _ _ _ fact718 fact730 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact748 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1511 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1512 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic62 _ _ _ _ _ fact747 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact749 : SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact702 fact513 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact750 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact751 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact750 fact735 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact752 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1519 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1520 : Nonempty TopologyByExample.NatTopScottSpace := condition490
  propLogic55 _ _ _ fact522 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact753 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact720 fact524 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact754 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact751 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))
theorem fact755 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact756 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact757 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic4 _ _ fact756 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact758 : Countable ℚ := inferInstance
theorem fact759 : SigmaCompactSpace ℚ :=
  propLogic4 _ _ fact758 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact760 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact761 : T2Space ℚ :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact762 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact763 : ¬(LocallyCompactSpace ℚ) :=
  propLogic3 _ _ fact762 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact764 : ¬(BaireSpace ℚ) :=
  propLogic63 _ _ _ _ _ fact757 fact759 fact761 fact763 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition765 : Nonempty ℚ := by
  have h1540 : Nonempty ℚ := inferInstance
  exact h1540
theorem fact766 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1539 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1541 : Nonempty ℚ := condition765
  propLogic50 _ _ _ _ _ _ _ fact764 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact767 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1544 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1545 : Nonempty ℚ := condition765
  propLogic64 _ _ _ _ _ fact693 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact768 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic9 _ _ _ fact704 fact758 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact769 : T1Space ℚ :=
  propLogic5 _ _ fact761 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact770 : TopologyByExample.DSpace ℚ :=
  propLogic5 _ _ fact769 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact771 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic9 _ _ _ fact707 fact770 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact772 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact693 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact773 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1558 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1559 : Nonempty ℚ := condition765
  propLogic45 _ _ _ fact772 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact774 : TopologyByExample.SoberSpace ℚ :=
  propLogic5 _ _ fact761 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact775 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic9 _ _ _ fact750 fact774 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact776 : TopologyByExample.TDSpace ℚ :=
  propLogic5 _ _ fact769 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact777 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic9 _ _ _ fact718 fact776 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact778 : T0Space ℚ :=
  propLogic5 _ _ fact769 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact779 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic9 _ _ _ fact720 fact778 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact780 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic9 _ _ _ fact706 fact769 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact781 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact782 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1576 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1577 : Nonempty ℚ := condition765
  propLogic46 _ _ _ fact781 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact783 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
theorem fact784 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact781 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact785 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic27 _ _ _ fact720 fact784 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact786 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1586 : Nonempty TopologyByExample.TwoLimitSequence := condition688
  have _h1587 : Nonempty ℚ := condition765
  propLogic46 _ _ _ fact785 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact787 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic35 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact788 : FirstCountableTopology ℚ :=
  propLogic5 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact789 : SecondCountableTopology ℚ :=
  propLogic20 _ _ _ fact758 fact788 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact790 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic5 _ _ fact789 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact791 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact792 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic65 _ _ _ _ fact787 fact790 fact791 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact793 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact794 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact795 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact796 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact795 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact797 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact798 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic66 _ _ fact761 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact799 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact800 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact801 : RegularSpace ℚ :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact802 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic67 _ _ _ fact761 fact801 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact803 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact804 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic9 _ _ _ fact787 fact803 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact805 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact799 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact806 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic5 _ _ fact790 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact807 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic68 _ _ fact760 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact808 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic21 _ _ _ fact807 fact792 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact809 : ¬(T1Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact808 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact810 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact809 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact811 : ¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact810 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact799 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact813 : ¬(T2Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact809 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact814 : ¬(TotallySeparatedSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact815 : ¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic27 _ _ _ fact787 fact814 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact816 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact817 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact818 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact819 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic65 _ _ _ _ fact816 fact817 fact818 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact820 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic51 _ _ _ fact819 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact821 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact822 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact821 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact823 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact824 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact822 fact823 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact825 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact826 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact827 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact825 fact826 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact828 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact829 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact830 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact828 fact829 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact831 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact832 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact831 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact833 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact832 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact834 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact833 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact835 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact836 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact837 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact835 fact836 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact838 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact821 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact839 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact838 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact840 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact826 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact841 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact840 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact842 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact839 fact841 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact843 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic51 _ _ _ fact818 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact844 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact833 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact845 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact844 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact846 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact821 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact847 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact817 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact848 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact846 fact847 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact849 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact850 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact831 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact851 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact850 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact852 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic19 _ _ _ fact849 fact851 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact853 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic37 _ _ _ fact835 fact852 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact854 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact853 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact855 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact838 fact840 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact856 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact833 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact857 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact856 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact858 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact859 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact858 fact846 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact860 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact859 fact817 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact861 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact862 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic51 _ _ _ fact861 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact863 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact864 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact863 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact865 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic69 _ _ _ fact864 fact816 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact866 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact867 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact866 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact868 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic19 _ _ _ fact849 fact867 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact869 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic29 _ _ _ fact863 fact868 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact870 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact869 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact871 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact872 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact849 fact858 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact873 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact872 fact850 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact874 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic28 _ _ _ fact871 fact873 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact875 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact874 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact876 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic46 _ _ _ fact852 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact877 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact726 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact878 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact501 fact172 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact879 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact173 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact880 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact504 fact174 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact881 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact495 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact882 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact881 fact176 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact883 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact499 fact177 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact884 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact502 fact178 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact885 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact506 fact180 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact886 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact508 fact181 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact887 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact182 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact888 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact514 fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact889 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact890 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic7 _ _ _ fact495 fact889 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact891 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact890 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact892 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact505 fact179 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact893 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic20 _ _ _ fact504 fact510 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact894 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact893 fact186 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact895 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact513 fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact896 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact190 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact897 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact522 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact898 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact524 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact899 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact900 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact526 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact901 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact900 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact902 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact903 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact900 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact904 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic27 _ _ _ fact524 fact903 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact905 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact904 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact906 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic70 _ _ _ fact726 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact907 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1794 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h1795 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact646 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact908 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact907 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact909 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact908 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact910 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1802 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h1803 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact645 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact911 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact910 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact912 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact911 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition913 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1810 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1810
theorem fact914 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1811 : Nonempty TopologyByExample.KhalimskyLine := condition913
  have _h1812 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic43 _ _ _ _ _ fact199 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact915 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact914 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact916 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact915 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact917 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1819 : Nonempty TopologyByExample.KhalimskyLine := condition913
  have _h1820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact833 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact918 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact917 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact919 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact918 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact920 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact839 fact203 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact921 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact352 fact180 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact922 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact920 fact921 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact923 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic73 _ _ _ fact506 fact922 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact924 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact858 fact204 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact925 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact378 fact181 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact926 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact924 fact925 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact927 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic73 _ _ _ fact508 fact926 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact928 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1843 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h1844 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic51 _ _ _ fact182 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact929 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact928 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact930 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact929 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact931 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic70 _ _ _ fact889 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact932 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1853 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic44 _ _ fact361 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact933 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact932 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact934 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact933 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact935 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact838 fact202 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact936 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact351 fact179 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact937 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact935 fact936 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact938 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic73 _ _ _ fact505 fact937 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact939 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1868 : Nonempty TopologyByExample.KhalimskyLine := condition913
  have _h1869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition391
  propLogic46 _ _ _ fact856 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact940 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact939 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact941 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact940 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact942 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1876 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h1877 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic47 _ _ _ _ _ fact670 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact943 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact942 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact944 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact943 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact945 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1884 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic44 _ _ fact672 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact946 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact945 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact947 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact946 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact948 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1891 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h1892 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic46 _ _ _ fact367 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact949 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact948 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact950 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact949 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact951 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic70 _ _ _ fact522 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact952 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact864 fact212 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact953 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact372 fact188 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact954 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact952 fact953 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact955 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic73 _ _ _ fact524 fact954 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact956 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1909 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition343
  have _h1910 : Nonempty TopologyByExample.NatUpperSpace := condition441
  propLogic47 _ _ _ _ _ fact363 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact957 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic55 _ _ _ fact956 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact958 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic71 _ _ _ fact957 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact959 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact960 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact675 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact961 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact962 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact963 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact962 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact964 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact965 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact963 fact964 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact966 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact962 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact967 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact968 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition969 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1935 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1935
  have h1936 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1935
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1936
  have h1934 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1935
    let h_infinite := h1936
    exact (inferInstance))
  exact h1934
theorem fact970 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1933 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1937 : Nonempty (WithDiscreteTopology ℝ) := condition969
  propLogic48 _ _ _ _ _ _ _ fact960 fact965 fact968 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact971 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact959 fact970 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact972 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1942 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1943 : Nonempty (WithDiscreteTopology ℝ) := condition969
  propLogic64 _ _ _ _ _ fact650 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact973 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact972 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact974 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1950 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1950
  have h1951 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1950
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1951
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1950
    let h_infinite := h1951
    exact (Infinite.not_finite))
theorem fact975 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact961 fact974 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact976 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1953 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1954 : Nonempty (WithDiscreteTopology ℝ) := condition969
  propLogic51 _ _ _ fact975 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact977 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact976 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact978 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact979 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact978 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact980 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact981 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact982 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact980 fact981 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact983 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact982 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact984 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact983 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact985 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact654 fact984 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact986 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact979 fact985 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact987 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact988 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact987 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact989 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact988 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact990 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact965 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact991 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact657 fact990 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact992 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact989 fact991 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact993 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1986 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1986
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1986
    exact (not_countable))
theorem fact994 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1987 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h1988 : Nonempty (WithDiscreteTopology ℝ) := condition969
  propLogic51 _ _ _ fact993 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact995 : ¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact994 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact996 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact997 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact996 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact998 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact999 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact998 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1000 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact987 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1001 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1002 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact962 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1003 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact1001 fact1002 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1004 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact1000 fact1003 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1005 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic7 _ _ _ fact978 fact998 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1006 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact1005 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1007 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact656 fact965 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1008 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact988 fact1007 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1010 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2017 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h2018 : Nonempty (WithDiscreteTopology ℝ) := condition969
  propLogic51 _ _ _ fact1009 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1011 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1010 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1012 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1013 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1014 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact983 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1015 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact1013 fact1014 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1016 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact1017 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact1016 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1018 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact661 fact1017 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1019 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact1015 fact1018 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1020 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact1012 fact1019 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1021 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1022 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact1021 fact993 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1023 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2043 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  propLogic44 _ _ fact1022 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1024 : ¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic55 _ _ _ fact1023 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1025 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1026 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic28 _ _ _ fact1025 fact996 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1027 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact1026 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1028 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact1027 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1029 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact1021 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1030 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact676 fact1029 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1031 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic72 _ _ _ fact1025 fact1030 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1032 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1033 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact1032 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1034 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1032 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1035 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact1034 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1036 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact1026 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1037 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1034 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1038 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic27 _ _ _ fact1025 fact1037 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1039 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic59 _ _ _ fact1038 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1040 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1041 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact1040 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1042 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1043 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic20 _ _ _ fact1040 fact1042 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1044 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact1043 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1045 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2081 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2081
theorem fact1046 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2080 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h2082 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1045
  propLogic48 _ _ _ _ _ _ _ fact960 fact1041 fact1044 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1047 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact959 fact1046 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1048 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2087 : Nonempty TopologyByExample.PosetTwoZeros := condition643
  have _h2088 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1045
  propLogic64 _ _ _ _ _ fact650 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1049 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic55 _ _ _ fact1048 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1050 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic59 _ _ _ fact996 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1051 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1052 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic5 _ _ fact1051 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1053 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic9 _ _ _ fact1001 fact1052 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1054 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1000 fact1053 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1055 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic9 _ _ _ fact1013 fact1040 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1056 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic9 _ _ _ fact661 fact1042 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1057 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic20 _ _ _ fact1055 fact1056 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1058 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1012 fact1057 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1059 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1060 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic20 _ _ _ fact1059 fact1000 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1061 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic20 _ _ _ fact659 fact1001 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1062 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic9 _ _ _ fact1061 fact1051 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1063 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1060 fact1062 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1064 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic59 _ _ _ fact1027 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1065 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1066 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic9 _ _ _ fact676 fact1065 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1067 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1025 fact1066 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic59 _ _ _ fact1026 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1069 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact172 fact388 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1070 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic70 _ _ _ fact173 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1071 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact174 fact394 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1072 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic71 _ _ _ fact395 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1073 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact177 fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1074 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact178 fact399 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1075 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact180 fact402 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1076 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic70 _ _ _ fact182 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1077 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact184 fact410 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1078 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact179 fact414 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1079 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic71 _ _ _ fact416 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1080 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact187 fact417 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1081 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic70 _ _ _ fact190 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1082 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic73 _ _ _ fact188 fact422 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1083 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic70 _ _ _ fact189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1084 : ¬(AlexandrovDiscrete (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact491 («conditional_rule.sum-alexandrov» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1085 : ¬(TopologyByExample.BSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact492 («conditional_rule.sum-b-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1086 : ¬(TopologyByExample.CSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact494 («conditional_rule.sum-c-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1087 : TopologyByExample.CoherentSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact610 fact497 («conditional_rule.sum-coherent» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1088 : ¬(CompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic59 _ _ _ fact613 («conditional_rule.sum-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1089 : PrespectralSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact619 fact503 («conditional_rule.sum-compact-open-basis» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1090 : TopologyByExample.CoreCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact621 fact507 («conditional_rule.sum-core-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1091 : ¬(Countable (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic59 _ _ _ fact622 («conditional_rule.sum-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1092 : TopologyByExample.DSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact625 fact511 («conditional_rule.sum-d-space» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1093 : ¬(Finite (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact512 («conditional_rule.sum-finite» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1094 : FirstCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact628 fact515 («conditional_rule.sum-first-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1095 : LocallyCompactSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact629 fact518 («conditional_rule.sum-locally-compact» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1096 : ¬(TopologicalSpace.NoetherianSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic59 _ _ _ fact630 («conditional_rule.sum-noetherian» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact519 («conditional_rule.sum-scott» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1098 : SecondCountableTopology (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact632 fact520 («conditional_rule.sum-second-countable» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1099 : ¬(TopologyByExample.SoberSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact521 («conditional_rule.sum-sober» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1100 : ¬(TopologyByExample.TDSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact523 («conditional_rule.sum-t-d» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1101 : T0Space (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic72 _ _ _ fact640 fact525 («conditional_rule.sum-t0» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1102 : ¬(TopologyByExample.WellFilteredSpace (((ℕ) × (ℕ → Bool)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic55 _ _ _ fact530 («conditional_rule.sum-well-filtered» (X := ((ℕ) × (ℕ → Bool))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1103 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1104 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact1103 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1105 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact1104 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1106 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic55 _ _ _ fact1105 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1107 : ¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1106 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1108 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic55 _ _ _ fact1104 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1109 : ¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1108 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1110 : ¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact173 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1111 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1112 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact393 fact1111 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1113 : TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1112 fact174 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1114 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2212 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2212
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1115 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact396 fact1114 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1116 : CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1115 fact177 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1117 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic55 _ _ _ fact1103 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1118 : ¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1117 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1119 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1111 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1120 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact1119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1121 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact401 fact1120 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1122 : TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1121 fact180 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1123 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1124 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact405 fact1123 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1125 : Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1124 fact181 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1126 : ¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact182 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1127 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2237 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2237
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1128 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ fact1127 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1129 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact409 fact1128 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1130 : FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1129 fact184 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1131 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact400 fact1119 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1132 : LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1131 fact179 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic59 _ _ _ fact415 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1134 : ¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1133 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1135 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact404 fact1127 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1136 : SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1135 fact187 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1137 : ¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact190 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1138 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ _ fact1111 fact1105 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1139 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic55 _ _ _ fact1138 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1140 : ¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1139 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1141 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1142 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic72 _ _ _ fact403 fact1141 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1143 : T0Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic69 _ _ _ fact1142 fact188 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1144 : ¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact189 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1145 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact863 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1146 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1147 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic69 _ _ _ fact1145 fact1146 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1148 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact1147 fact1047 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1149 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic51 _ _ _ fact1049 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1150 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic51 _ _ _ fact1050 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1151 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact1152 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact1151 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1153 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic69 _ _ _ fact846 fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1154 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact1153 fact1054 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1155 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1156 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic20 _ _ _ fact825 fact1155 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1157 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1158 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic69 _ _ _ fact1156 fact1157 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1159 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact1158 fact1058 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1160 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic69 _ _ _ fact859 fact1151 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1161 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact1160 fact1063 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1162 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic51 _ _ _ fact1064 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1163 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact1164 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic69 _ _ _ fact864 fact1163 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1165 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact1164 fact1067 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1166 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic51 _ _ _ fact1068 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1167 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
theorem fact1168 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1167 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1169 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
theorem fact1170 : T2Space TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1169 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
theorem fact1171 : T1Space TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1170 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
theorem fact1172 : TopologyByExample.TDSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1171 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ThomasPlank)))
theorem fact1173 : ¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact1172 fact1168 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1174 : ¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1173 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1175 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.scatteredSpace
theorem fact1176 : BaireSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1175 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ThomasPlank)))
theorem fact1177 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
theorem fact1178 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1177 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1179 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1178 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1180 : TotallyDisconnectedSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1169 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThomasPlank)))
theorem fact1181 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
theorem fact1182 : ZeroDimensionalSpace TopologyByExample.ThomasPlank :=
  propLogic74 _ _ _ _ fact1170 fact1180 fact1181 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
theorem fact1183 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ _ fact1170 fact1181 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
theorem fact1184 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ _ fact1183 fact1181 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1185 : PrespectralSpace TopologyByExample.ThomasPlank :=
  propLogic10 _ _ _ fact1182 fact1184 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
theorem fact1186 : TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1184 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1187 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ThomasPlank.not_countableChainCondition
theorem fact1188 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1187 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ThomasPlank)))
theorem fact1189 : ¬(Countable TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1188 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1190 : TopologyByExample.DSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1171 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact1172 fact1168 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1192 : ¬(SecondCountableTopology TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1167 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1193 : TopologyByExample.SoberSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1170 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ThomasPlank)))
theorem fact1194 : T0Space TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact1175 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasPlank)))
theorem fact1195 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact1196 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic65 _ _ _ _ fact1065 fact1051 fact1195 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1197 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact1198 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1197 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1199 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic9 _ _ _ fact1041 fact1044 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1200 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1201 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1202 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic5 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1203 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact1204 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1203 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1205 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1204 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1206 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1205 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1207 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
theorem fact1208 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic20 _ _ _ fact1040 fact1042 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1209 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1204 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1210 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic21 _ _ _ fact1041 fact1197 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
