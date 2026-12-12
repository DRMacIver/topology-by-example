/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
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
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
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
theorem fact45 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact46 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact47 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact48 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact49 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact50 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact51 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact52 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact53 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact54 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact53 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact55 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic9 _ _ _ fact52 fact54 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact56 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact57 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact58 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact59 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact60 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact61 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact62 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact63 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact62 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact64 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact56 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact65 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact66 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact67 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact68 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact69 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact70 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact71 : T2Space Circle :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact72 : T1Space Circle :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact73 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact74 : ¬(DiscreteTopology Circle) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact75 : ¬(AlexandrovDiscrete Circle) :=
  propLogic12 _ _ _ fact72 fact74 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact76 : TopologyByExample.KCSpace Circle :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact77 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact78 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic13 _ _ _ _ _ fact77 fact71 fact70 fact73 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact79 : ¬(PrespectralSpace Circle) :=
  propLogic0 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact80 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact81 : CountablyCompactSpace Circle :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact82 : RegularSpace Circle :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact83 : BaireSpace Circle :=
  propLogic9 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact84 : TopologyByExample.TDSpace Circle :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact85 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic7 _ _ _ fact84 fact75 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact86 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact87 : LocallyCompactSpace Circle :=
  propLogic14 _ _ _ fact86 fact77 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact88 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact90 : ¬(Countable Circle) :=
  propLogic15 _ _ _ fact74 fact89 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact91 : TopologyByExample.DSpace Circle :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact92 : FirstCountableTopology Circle :=
  propLogic5 _ _ fact70 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact93 : TopologicalSpace.SeparableSpace Circle :=
  propLogic14 _ _ _ fact86 fact77 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact94 : T0Space Circle :=
  propLogic14 _ _ _ fact93 fact89 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact95 : SecondCountableTopology Circle :=
  propLogic16 _ _ _ fact70 fact93 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact96 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic11 _ _ _ _ fact94 fact95 fact90 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact97 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic7 _ _ _ fact84 fact75 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact98 : TopologyByExample.SoberSpace Circle :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact99 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact100 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact101 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition102 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h169 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition103 : Nonempty TopologyByExample.NatUpperSpace := by
  have h171 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h171
theorem fact104 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h170 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h172 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact101 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact105 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact106 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact105 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact107 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact108 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact109 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h181 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h182 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact108 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact110 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact109 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact111 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact110 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact112 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact113 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h191 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h192 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact107 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact114 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact113 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact115 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact114 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact116 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition117 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h199 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition118 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h201 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h201
theorem fact119 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h200 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h202 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic22 _ _ _ _ _ fact116 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact120 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact119 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact121 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact120 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact122 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact123 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact124 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact125 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact122 fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact126 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact127 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact128 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact129 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact130 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact127 fact129 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact131 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact125 fact130 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact132 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic6 _ _ fact131 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact133 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact134 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact135 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact134 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact136 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact137 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact138 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact139 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact140 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact135 fact139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact141 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact142 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact143 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact142 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact144 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact145 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact146 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact147 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact143 fact146 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact148 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact140 fact147 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact149 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic6 _ _ fact148 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact150 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact151 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact152 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact153 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact154 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact155 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact153 fact154 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact156 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact152 fact155 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact157 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic6 _ _ fact156 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact158 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact159 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h257 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h258 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic25 _ _ _ fact158 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact160 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact159 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact161 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact160 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact162 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact163 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h265 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h266 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact162 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact164 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact163 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact165 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact164 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact166 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h273 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic26 _ _ fact100 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact167 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact166 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact168 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact167 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h280 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  let : Nonempty TopologyByExample.PosetTwoZeros := h280
  have h281 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  let : Nonempty TopologyByExample.NatTopScottSpace := h281
  have h279 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition170 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h282 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition169
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h282
  have h278 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h278
theorem fact171 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h283 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition170
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact172 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact134 fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact173 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact142 fact145 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact174 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact172 fact173 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact175 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic6 _ _ fact174 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact176 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact177 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h298 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h299 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic23 _ _ _ fact176 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact178 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact177 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact178 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact180 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact181 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h306 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h307 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic28 _ _ _ _ _ fact180 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact181 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact183 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic29 _ _ _ fact182 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact184 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact185 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h316 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic26 _ _ fact184 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact186 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact185 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact187 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact186 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact188 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact189 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact190 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h325 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h326 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact189 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact191 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact190 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact192 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact191 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact193 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact194 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h333 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h334 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic18 _ _ _ fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact195 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact194 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact196 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact195 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact197 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact198 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact199 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact200 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact201 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact202 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact203 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact204 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact205 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact200 fact204 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact206 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic6 _ _ fact205 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact207 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h351 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition170
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact208 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h354 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition170
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact209 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h359 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h360 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic28 _ _ _ _ _ fact188 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact210 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact209 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact211 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact210 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact212 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h365 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition170
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact213 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact214 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h369 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h369
  have h370 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h369
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h370
  have h371 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h369
    let h_nontrivial := h370
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h371
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h369
    let h_nontrivial := h370
    let h_nonempty := h371
    exact (inferInstance))
theorem fact215 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact216 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact217 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact216 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact218 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact219 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact220 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact221 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact222 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact223 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact224 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact223 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact225 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact226 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact227 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact226 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact228 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h395 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h395
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h395
    exact (not_countable))
theorem fact229 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact230 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ fact214 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact231 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact232 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact213 fact230 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact233 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact234 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact235 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact218 fact229 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact236 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact216 fact228 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact237 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact218 fact229 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact238 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact239 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ _ fact238 fact213 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact240 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic36 _ _ _ _ _ fact219 fact216 fact231 fact228 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact241 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact242 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact243 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact244 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact245 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact246 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact243 fact245 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact247 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact248 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact249 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact250 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact251 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact252 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact253 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact252 fact243 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact254 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact253 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact255 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact256 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact257 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact255 fact256 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact258 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic37 _ _ _ _ fact251 fact254 fact257 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact259 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact260 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic38 _ _ _ fact258 fact259 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact261 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact247 fact243 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact262 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact261 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact263 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact264 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact251 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact265 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic34 _ _ _ fact253 fact256 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact266 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic39 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact267 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact266 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact268 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact261 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact269 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic30 _ _ _ fact268 fact248 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact270 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact271 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact272 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic16 _ _ _ fact247 fact243 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact273 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact272 fact245 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact274 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact273 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact275 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact276 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact277 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact276 fact246 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact278 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact279 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact280 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact281 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact282 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact283 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic40 _ _ _ fact280 fact282 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact284 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic30 _ _ _ fact199 fact193 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact285 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact286 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic33 _ _ _ fact137 fact285 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact287 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact288 : BaireSpace TopologyByExample.NatTopScottSpace :=
  propLogic9 _ _ _ fact138 fact287 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact289 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact123 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact290 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact291 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact292 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact151 fact137 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact293 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic5 _ _ fact292 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact294 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic7 _ _ _ fact123 fact291 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact295 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic33 _ _ _ fact137 fact285 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact296 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact297 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact298 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact299 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic40 _ _ _ fact199 fact298 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact300 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact101 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact301 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact108 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact302 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact303 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact302 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact304 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact107 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact305 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact306 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact305 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact307 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact141 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact308 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact143 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact309 : Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact153 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact310 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact311 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact310 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact312 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact162 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact313 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact100 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact314 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h547 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact315 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact142 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact180 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact317 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact184 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact318 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact189 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact319 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic5 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact320 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact319 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact321 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact202 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact322 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h564 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact323 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h567 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic20 _ _ fact188 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact325 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h572 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact326 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact260 («conditional_rule.open-extension-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact327 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact267 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact328 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact269 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact329 : Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ fact252 («conditional_rule.open-extension-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact330 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ fact270 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact331 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact274 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact332 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact248 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact333 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic21 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact334 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic1 _ _ fact327 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact335 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact278 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact336 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic41 _ _ fact279 («conditional_rule.open-extension-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact337 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ fact276 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact338 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ fact280 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact339 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic43 _ _ _ _ fact329 fact333 fact334 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact340 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic42 _ _ fact268 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact341 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact342 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h609 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h608 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact341 h609
    exact h608
theorem fact343 : T1Space TopologyByExample.LongRay :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact344 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact345 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact346 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact347 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact343 fact346 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact348 : ¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact347 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact349 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact348 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact350 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact342 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact351 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact352 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact351 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact353 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact344 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact354 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact352 fact353 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact355 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ _ fact350 fact354 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact356 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact355 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact357 : ¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact358 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact357 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact359 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact360 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact359 fact347 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact361 : ¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact360 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact362 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact361 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact363 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition364 : Nonempty TopologyByExample.Telophase := by
  have h645 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition365 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h647 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h647
theorem fact366 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h646 : Nonempty TopologyByExample.Telophase := condition364
  have _h648 : Nonempty TopologyByExample.HofmannLawsonSpace := condition365
  propLogic22 _ _ _ _ _ fact363 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact367 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic18 _ _ _ fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact368 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact367 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact369 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic21 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact370 : ¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact371 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact370 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact372 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact373 : RegularSpace TopologyByExample.LongRay :=
  propLogic9 _ _ _ fact342 fact372 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact374 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic9 _ _ _ fact373 fact372 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact375 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact374 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact376 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact377 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic5 _ _ fact376 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact378 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
theorem fact379 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic10 _ _ _ fact377 fact378 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact380 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic24 _ _ _ fact375 fact379 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact381 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic6 _ _ fact380 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact382 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact383 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact384 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact385 : ¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact384 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact386 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact385 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact387 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
theorem fact388 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h683 : Nonempty TopologyByExample.Telophase := condition364
  have _h684 : Nonempty TopologyByExample.HofmannLawsonSpace := condition365
  propLogic18 _ _ _ fact387 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact389 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic18 _ _ _ fact388 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact390 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact389 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact391 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact392 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact393 : ¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact392 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact394 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact393 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact395 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact396 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact397 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact398 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
theorem fact399 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic5 _ _ fact398 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact400 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic10 _ _ _ fact397 fact399 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact401 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic24 _ _ _ fact395 fact400 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact402 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic6 _ _ fact401 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact403 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
theorem fact404 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h707 : Nonempty TopologyByExample.Telophase := condition364
  have _h708 : Nonempty TopologyByExample.HofmannLawsonSpace := condition365
  propLogic44 _ _ _ fact403 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact405 : ¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic18 _ _ _ fact404 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact406 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact405 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact407 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact408 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact407 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact409 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact408 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact410 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic7 _ _ _ fact359 fact347 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact411 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact410 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact412 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact411 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact413 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact383 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact414 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic23 _ _ _ fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact415 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact414 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact416 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic40 _ _ _ fact378 fact403 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact417 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h735 : Nonempty TopologyByExample.Telophase := condition364
  have _h736 : Nonempty TopologyByExample.HofmannLawsonSpace := condition365
  propLogic18 _ _ _ fact416 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact418 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic18 _ _ _ fact417 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact419 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact418 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact420 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
theorem fact421 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h743 : Nonempty TopologyByExample.Telophase := condition364
  have _h744 : Nonempty TopologyByExample.HofmannLawsonSpace := condition365
  propLogic18 _ _ _ fact420 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact422 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic18 _ _ _ fact421 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact423 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact422 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact424 : T0Space TopologyByExample.LongRay :=
  propLogic5 _ _ fact343 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact425 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact426 : T0Space TopologyByExample.Telophase :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact427 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
theorem fact428 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic10 _ _ _ fact426 fact427 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact429 : T0Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic24 _ _ _ fact424 fact428 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact430 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic6 _ _ fact429 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact431 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic45 _ _ _ fact427 fact387 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact432 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))) :=
  have _h763 : Nonempty TopologyByExample.Telophase := condition364
  have _h764 : Nonempty TopologyByExample.HofmannLawsonSpace := condition365
  propLogic46 _ _ _ _ _ fact431 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.HofmannLawsonSpace)))
theorem fact433 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))) :=
  propLogic18 _ _ _ fact432 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))
theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace))))) :=
  propLogic20 _ _ fact433 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.HofmannLawsonSpace)))))
theorem fact435 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact436 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact437 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact438 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic47 _ _ _ _ fact435 fact436 fact437 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact439 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact440 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact439 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact441 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact440 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact442 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact443 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic33 _ _ _ fact440 fact442 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact444 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact445 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic9 _ _ _ fact441 fact444 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact446 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact447 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact448 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact439 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact449 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact441 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact450 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact437 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact451 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic5 _ _ fact436 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact452 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact453 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact454 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact455 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic3 _ _ fact454 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact456 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact457 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic33 _ _ _ fact440 fact442 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact458 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact459 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact460 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic40 _ _ _ fact435 fact459 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact461 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h803 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h804 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact101 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact462 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h807 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h808 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact108 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact463 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h811 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h812 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic48 _ _ _ _ _ _ _ fact302 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact464 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h815 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h816 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact107 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact465 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact126 fact123 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact466 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic5 _ _ fact465 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact467 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact127 fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact468 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact141 fact290 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact469 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact143 fact139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact470 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact153 fact151 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact471 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h831 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic26 _ _ fact100 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact472 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact142 fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact473 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h836 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic26 _ _ fact184 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact474 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h839 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  have _h840 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic25 _ _ _ fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact475 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact202 fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact476 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact477 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact476 fact144 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact478 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact476 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact479 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact480 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact478 fact479 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact481 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition482 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h855 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h856 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h855
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h856
  have h854 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h855
    let h_nonempty := h856
    exact (inferInstance))
  exact h854
theorem fact483 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h857 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h858 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic49 _ _ _ _ _ _ _ fact481 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact484 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact478 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact485 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact486 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact484 fact485 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact487 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact488 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact487 fact128 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact489 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic5 _ _ fact488 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
theorem fact490 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h872 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h872
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact491 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact490 fact129 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact492 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact487 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact493 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ fact128 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact494 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact492 fact493 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact495 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact476 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact496 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact495 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact497 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact496 fact146 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact498 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h889 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h889
  have h890 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h889
    let h_countable_bounded := h890
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact499 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact500 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h892 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h893 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact499 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact501 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact502 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h896 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h897 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact501 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact503 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact504 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact505 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h902 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h903 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact504 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact506 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact476 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact507 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact508 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact506 fact507 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact509 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact510 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic45 _ _ _ fact509 fact501 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact511 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact510 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact512 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h917 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h918 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic50 _ _ _ fact511 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact513 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact495 fact145 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact514 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h923 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h924 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic28 _ _ _ _ _ fact503 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact515 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact498 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact516 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h929 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic26 _ _ fact515 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact517 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact510 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact518 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h934 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h935 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact517 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact519 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic35 _ _ _ fact509 fact476 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact520 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic35 _ _ _ fact203 fact144 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact521 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact519 fact520 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact522 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic9 _ _ _ fact509 fact203 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact523 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact524 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h948 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h949 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact523 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact525 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact526 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h954 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h955 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact525 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact527 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h958 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h959 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic28 _ _ _ _ _ fact510 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact528 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact529 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact530 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact531 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact515 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact532 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic30 _ _ _ fact530 fact531 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact533 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact534 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h973 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h974 : Nonempty TopologyByExample.NatUpperSpace := condition103
  propLogic17 _ _ _ fact533 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact535 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact536 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact537 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic30 _ _ _ fact535 fact536 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition538 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h980 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h980
theorem fact539 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h979 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h981 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic25 _ _ _ fact537 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact540 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact541 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact542 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h986 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h987 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic25 _ _ _ fact541 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact543 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h991 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h991
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact544 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact545 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact544 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact546 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact547 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact548 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact547 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact549 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h998 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h999 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic51 _ _ _ _ _ _ _ fact543 fact546 fact548 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact550 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1002 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h1003 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic25 _ _ _ fact540 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact551 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact487 fact544 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact552 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic5 _ _ fact551 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact553 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact544 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact554 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact490 fact553 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact555 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact492 fact545 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact556 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact546 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact557 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact496 fact556 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact558 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1020 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h1021 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic17 _ _ _ fact501 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact559 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact560 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact559 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact561 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact506 fact560 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact562 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact495 fact546 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact563 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1030 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h1031 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic28 _ _ _ _ _ fact503 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact564 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1034 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h1035 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic17 _ _ _ fact517 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact565 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1038 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h1039 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic25 _ _ _ fact536 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact566 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic9 _ _ _ fact509 fact535 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact567 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1044 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition482
  have _h1045 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition538
  propLogic28 _ _ _ _ _ fact510 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact568 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1051 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1051
  (by
    let X := ℕ
    let h_infinite := h1051
    exact (inferInstance))
theorem fact569 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1053 : Countable ℕ := inferInstance
  let : Countable ℕ := h1053
  have h1054 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1054
  (by
    let X := ℕ
    let h_countable := h1053
    let h_infinite := h1054
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact570 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic52 _ _ _ fact568 fact569 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact571 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition572 : Nonempty (CofiniteTopology ℕ) := by
  have h1058 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1058
  have h1057 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1058
    exact (inferInstance))
  exact h1057
theorem fact573 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1059 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1060 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact571 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact574 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact575 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact576 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact577 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact578 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic39 _ _ _ fact575 fact577 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact579 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact580 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1072 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1073 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact579 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact581 : Countable (CofiniteTopology ℕ) :=
  have h1079 : Countable ℕ := inferInstance
  let : Countable ℕ := h1079
  (by
    let X := ℕ
    let h_countable := h1079
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact582 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1081 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1081
  (by
    let X := ℕ
    let h_infinite := h1081
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact583 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic53 _ _ _ _ fact581 fact574 fact582 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact584 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1083 : Nonempty (CofiniteTopology ℕ) := condition572
  propLogic3 _ _ fact583 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact585 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1085 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1086 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic48 _ _ _ _ _ _ _ fact584 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact586 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1089 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1090 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact578 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact587 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact588 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact587 fact123 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact589 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic5 _ _ fact588 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact590 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact591 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact590 fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact592 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact587 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact593 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact592 fact290 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact594 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact592 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact595 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact594 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact596 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact595 fact139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact597 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact581 fact151 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact598 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact575 fact285 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact599 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact600 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact599 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact601 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact600 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact602 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1118 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1119 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact601 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact603 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1124 : Countable ℕ := inferInstance
  let : Countable ℕ := h1124
  (by
    let X := ℕ
    let h_countable := h1124
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact604 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact603 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact605 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact604 fact293 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact606 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact607 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1130 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1131 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic50 _ _ _ fact606 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact608 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact594 fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact609 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact610 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ _ fact609 fact571 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact611 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1140 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1141 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic28 _ _ _ _ _ fact610 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact612 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact603 fact292 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact613 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1146 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1147 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact577 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact614 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1150 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1151 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic25 _ _ _ fact193 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact615 : T0Space (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact616 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic9 _ _ _ fact615 fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact617 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1158 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1159 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic25 _ _ _ fact296 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact618 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1163 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1163
  (by
    let X := ℕ
    let h_infinite := h1163
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact619 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1164 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1165 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact618 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact620 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1168 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1169 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic28 _ _ _ _ _ fact576 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact621 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact622 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1173 : Nonempty (CofiniteTopology ℕ) := condition572
  propLogic54 _ _ _ _ _ _ fact590 fact603 fact574 fact582 fact621 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact623 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1175 : Nonempty (CofiniteTopology ℕ) := condition572
  have _h1176 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic17 _ _ _ fact622 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact624 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1181 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1182 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1181
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1182
  (by
    let X := ℝ
    let h_continuum := h1181
    let h_uncountable := h1182
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact625 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact624 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition626 : Nonempty (CofiniteTopology ℝ) := by
  have h1185 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1186 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1185
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1186
  have h1187 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1185
    let h_uncountable := h1186
    exact (inferInstance))
  let : Infinite ℝ := h1187
  have h1184 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1185
    let h_uncountable := h1186
    let h_infinite := h1187
    exact (inferInstance))
  exact h1184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition627 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1189 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1189
theorem fact628 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1188 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1190 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact625 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact629 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact630 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact629 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact632 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact633 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic39 _ _ _ fact630 fact632 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact634 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact633 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact635 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1202 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1203 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact634 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact636 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact637 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact638 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact637 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact639 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact638 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact640 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact641 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact640 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact642 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have _h1212 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1213 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic51 _ _ _ _ _ _ _ fact636 fact639 fact641 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact643 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1216 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1217 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact633 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact644 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact645 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact644 fact637 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact646 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic5 _ _ fact645 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact647 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact648 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact637 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact649 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact647 fact648 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact650 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact644 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact651 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact650 fact638 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact652 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact650 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact653 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact652 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact654 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact639 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact655 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact653 fact654 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact656 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1243 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1244 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1243
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1244
  (by
    let X := ℝ
    let h_continuum := h1243
    let h_uncountable := h1244
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact657 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1246 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1247 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1246
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1247
  have h1248 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1246
    let h_uncountable := h1247
    exact (inferInstance))
  let : Infinite ℝ := h1248
  (by
    let X := ℝ
    let h_continuum := h1246
    let h_uncountable := h1247
    let h_infinite := h1248
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact658 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic55 _ _ _ _ fact629 fact656 fact657 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact659 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1250 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1251 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact658 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact660 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact661 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic9 _ _ _ fact660 fact641 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact662 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact630 fact661 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact663 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact664 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact665 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1262 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1263 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact664 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact666 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1266 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic26 _ _ fact624 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact667 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact668 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1271 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1272 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic50 _ _ _ fact667 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact669 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact652 fact639 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact670 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact629 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact670 fact625 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact672 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1281 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1282 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic28 _ _ _ _ _ fact671 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact673 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1285 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic26 _ _ fact663 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact674 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1288 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1289 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact632 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact675 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact676 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1292 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1293 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic25 _ _ _ fact675 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact677 : T0Space (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact629 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact678 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic9 _ _ _ fact677 fact660 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact679 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact675 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact680 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1302 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1303 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic25 _ _ _ fact679 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact681 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1307 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1308 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1307
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1308
  have h1309 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1307
    let h_uncountable := h1308
    exact (inferInstance))
  let : Infinite ℝ := h1309
  (by
    let X := ℝ
    let h_continuum := h1307
    let h_uncountable := h1308
    let h_infinite := h1309
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact682 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1310 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1311 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact681 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact683 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1314 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1315 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic28 _ _ _ _ _ fact631 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact684 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact681 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact685 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic40 _ _ _ fact677 fact684 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact686 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1322 : Nonempty (CofiniteTopology ℝ) := condition626
  have _h1323 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic17 _ _ _ fact685 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition687 : Nonempty ℕ := by
  have h1327 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1327
  have h1326 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1327
    exact (inferInstance))
  exact h1326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition688 : Nonempty (ℕ → Bool) := by
  have h1329 : Nonempty (ℕ → Bool) := inferInstance
  exact h1329
theorem fact689 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1328 : Nonempty ℕ := condition687
  have _h1330 : Nonempty (ℕ → Bool) := condition688
  propLogic25 _ _ _ fact5 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact690 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1333 : Nonempty ℕ := condition687
  have _h1334 : Nonempty (ℕ → Bool) := condition688
  propLogic25 _ _ _ fact12 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact691 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact692 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic5 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact693 : BaireSpace ℕ :=
  propLogic5 _ _ fact692 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact694 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h1342 : Nonempty ℕ := condition687
  have _h1343 : Nonempty (ℕ → Bool) := condition688
  propLogic51 _ _ _ _ _ _ _ fact693 fact27 fact44 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact695 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1346 : Nonempty ℕ := condition687
  have _h1347 : Nonempty (ℕ → Bool) := condition688
  propLogic25 _ _ _ fact11 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact696 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact697 : T2Space ℕ :=
  propLogic4 _ _ fact696 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact698 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact697 fact16 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact699 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic5 _ _ fact698 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
theorem fact700 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic5 _ _ fact699 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
theorem fact701 : ¬(Finite ℕ) :=
  have h1362 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1362
  (by
    let X := ℕ
    let h_infinite := h1362
    exact (Infinite.not_finite))
theorem fact702 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact691 fact701 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact703 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1364 : Nonempty ℕ := condition687
  have _h1365 : Nonempty (ℕ → Bool) := condition688
  propLogic17 _ _ _ fact702 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact704 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact705 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact706 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact707 : LocallyCompactSpace ℕ :=
  propLogic35 _ _ _ fact705 fact706 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact708 : PrespectralSpace ℕ :=
  propLogic10 _ _ _ fact704 fact707 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact709 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact708 fact28 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact710 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic5 _ _ fact707 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact711 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact710 fact29 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact712 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1382 : Nonempty ℕ := condition687
  have _h1383 : Nonempty (ℕ → Bool) := condition688
  propLogic25 _ _ _ fact30 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact713 : T1Space ℕ :=
  propLogic5 _ _ fact697 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact714 : TopologyByExample.DSpace ℕ :=
  propLogic5 _ _ fact713 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact715 : TopologyByExample.DSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact714 fact31 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact716 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact706 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact717 : FirstCountableTopology ℕ :=
  propLogic5 _ _ fact716 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact718 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact717 fact36 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact719 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact707 fact27 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact720 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1400 : Nonempty ℕ := condition687
  have _h1401 : Nonempty (ℕ → Bool) := condition688
  propLogic25 _ _ _ fact41 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact721 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h1404 : Nonempty ℕ := condition687
  have _h1405 : Nonempty (ℕ → Bool) := condition688
  propLogic56 _ _ _ _ _ fact42 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact722 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact716 fact40 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact723 : TopologyByExample.SoberSpace ℕ :=
  propLogic5 _ _ fact697 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact724 : TopologyByExample.SoberSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact723 fact43 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact725 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact691 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact726 : T0Space ℕ :=
  propLogic4 _ _ fact725 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact727 : AlexandrovDiscrete ℕ :=
  propLogic9 _ _ _ fact705 fact704 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact728 : TopologyByExample.TDSpace ℕ :=
  propLogic35 _ _ _ fact726 fact727 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact729 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact728 fact10 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact730 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic9 _ _ _ fact726 fact39 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact731 : TopologyByExample.WellFilteredSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic4 _ _ fact724 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((ℕ) × (ℕ → Bool))))
theorem fact732 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1428 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1429 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact101 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact733 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1432 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1433 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact108 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact734 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1436 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1437 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic57 _ _ _ _ _ _ _ fact302 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact735 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1440 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1441 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact107 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact736 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1444 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1445 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic22 _ _ _ _ _ fact116 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact737 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact738 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact739 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact738 fact141 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact740 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact135 fact143 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact741 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact150 fact153 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact742 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact743 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact742 fact310 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact744 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1460 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1461 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact162 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact745 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1464 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  propLogic26 _ _ fact100 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact746 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact747 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1469 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1470 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic44 _ _ _ fact746 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact748 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact134 fact142 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact749 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1475 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1476 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic23 _ _ _ fact176 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact750 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1479 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1480 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic46 _ _ _ _ _ fact180 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact751 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1483 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  propLogic26 _ _ fact184 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact752 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1486 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1487 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact189 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact753 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic35 _ _ _ fact198 fact133 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact754 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact753 fact319 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact755 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact198 fact202 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact756 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact757 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact758 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact757 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact759 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic43 _ _ _ _ fact150 fact756 fact758 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact760 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1500 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1501 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic23 _ _ _ fact759 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact761 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact762 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic43 _ _ _ _ fact127 fact153 fact761 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact763 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1508 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1509 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact762 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact764 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1512 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1513 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic46 _ _ _ _ _ fact188 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact765 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact762 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact766 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic40 _ _ _ fact202 fact765 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact767 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1520 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1521 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact766 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact768 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact769 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact770 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact771 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact769 fact770 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact772 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact771 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact773 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact737 fact772 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact774 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact197 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact775 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact776 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact777 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact778 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic9 _ _ _ fact776 fact777 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact779 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact775 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact780 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact779 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact781 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact780 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition782 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1553 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1553
  have h1554 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1553
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1554
  have h1552 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1553
    let h_infinite := h1554
    exact (inferInstance))
  exact h1552
theorem fact783 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1551 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1555 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic51 _ _ _ _ _ _ _ fact774 fact778 fact781 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact784 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact785 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact786 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact784 fact785 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact787 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1564 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1565 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic58 _ _ _ _ _ fact116 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact788 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1570 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1570
  have h1571 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1570
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1571
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1570
    let h_infinite := h1571
    exact (Infinite.not_finite))
theorem fact789 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact768 fact788 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact790 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1573 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1574 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic25 _ _ _ fact789 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact791 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact792 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact738 fact791 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact793 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact778 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact794 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact135 fact793 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact795 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1586 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1586
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1586
    exact (not_countable))
theorem fact796 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1587 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1588 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic25 _ _ _ fact795 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact797 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact779 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact798 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact799 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact742 fact798 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact800 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1597 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1598 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic25 _ _ _ fact788 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact801 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact802 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact775 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact803 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact801 fact802 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact804 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact116 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact805 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1609 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1610 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic50 _ _ _ fact804 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact806 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact134 fact778 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact789 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact808 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1617 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1618 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic25 _ _ _ fact807 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact809 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact786 fact799 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact810 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact811 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ _ fact810 fact795 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact812 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1627 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  propLogic26 _ _ fact811 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact813 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact784 fact742 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact814 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact779 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact815 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact813 fact814 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact816 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact810 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact817 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact198 fact816 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact818 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1640 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1641 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic17 _ _ _ fact759 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact819 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact804 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact820 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1646 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1647 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic17 _ _ _ fact819 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact821 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact815 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact822 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact823 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact824 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic32 _ _ _ fact823 fact758 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact825 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1656 : Nonempty TopologyByExample.PosetTwoZeros := condition117
  have _h1657 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic17 _ _ _ fact824 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact826 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1660 : Nonempty TopologyByExample.Telophase := condition364
  have _h1661 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic18 _ _ _ fact284 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact827 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact828 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact827 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact829 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1666 : Nonempty TopologyByExample.Telophase := condition364
  have _h1667 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic23 _ _ _ fact828 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact830 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact831 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1670 : Nonempty TopologyByExample.Telophase := condition364
  have _h1671 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic59 _ _ _ _ _ _ _ fact830 fact138 fact287 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact832 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact833 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic3 _ _ fact828 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact834 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact832 fact833 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact835 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1680 : Nonempty TopologyByExample.Telophase := condition364
  have _h1681 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic23 _ _ _ fact834 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact836 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1684 : Nonempty TopologyByExample.Telophase := condition364
  have _h1685 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic22 _ _ _ _ _ fact363 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact837 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact838 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact837 fact124 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact839 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1690 : Nonempty TopologyByExample.Telophase := condition364
  have _h1691 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic23 _ _ _ fact827 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact840 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact377 fact139 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact841 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic5 _ _ fact425 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact842 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact841 fact285 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact843 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact397 fact293 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact844 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1702 : Nonempty TopologyByExample.Telophase := condition364
  have _h1703 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic44 _ _ _ fact294 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact845 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact376 fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact846 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact832 fact833 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact847 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1710 : Nonempty TopologyByExample.Telophase := condition364
  have _h1711 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic60 _ _ _ _ _ fact846 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact848 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact396 fact292 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact849 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact850 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact849 fact286 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact851 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1718 : Nonempty TopologyByExample.Telophase := condition364
  have _h1719 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic18 _ _ _ fact193 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact852 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic10 _ _ _ fact426 fact199 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact853 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1724 : Nonempty TopologyByExample.Telophase := condition364
  have _h1725 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic18 _ _ _ fact296 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact854 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1728 : Nonempty TopologyByExample.Telophase := condition364
  have _h1729 : Nonempty TopologyByExample.NatTopScottSpace := condition118
  propLogic18 _ _ _ fact297 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact855 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic4 _ _ fact850 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
theorem fact856 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h1734 : Nonempty TopologyByExample.Telophase := condition364
  have _h1735 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic59 _ _ _ _ _ _ _ fact830 fact639 fact641 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact857 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1738 : Nonempty TopologyByExample.Telophase := condition364
  have _h1739 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic22 _ _ _ _ _ fact363 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact858 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact859 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1742 : Nonempty TopologyByExample.Telophase := condition364
  have _h1743 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic18 _ _ _ fact858 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact860 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic10 _ _ _ fact841 fact661 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact861 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact862 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic7 _ _ _ fact637 fact861 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact863 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1750 : Nonempty TopologyByExample.Telophase := condition364
  have _h1751 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic44 _ _ _ fact862 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact864 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic10 _ _ _ fact849 fact640 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact865 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1756 : Nonempty TopologyByExample.Telophase := condition364
  have _h1757 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic18 _ _ _ fact675 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact866 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic10 _ _ _ fact426 fact660 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact867 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1762 : Nonempty TopologyByExample.Telophase := condition364
  have _h1763 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic18 _ _ _ fact679 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact868 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact679 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact869 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1768 : Nonempty TopologyByExample.Telophase := condition364
  have _h1769 : Nonempty TopologyByExample.SpecRealSpace := condition627
  propLogic18 _ _ _ fact868 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact870 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition871 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1774 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1774
theorem fact872 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1775 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1776 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact101 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact873 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1779 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1780 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact108 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact874 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1783 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1784 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic57 _ _ _ _ _ _ _ fact302 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact875 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1787 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1788 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact107 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact876 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact877 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1791 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1792 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic22 _ _ _ _ _ fact876 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact878 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact879 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact878 fact127 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact880 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact881 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact880 fact141 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact882 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact880 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact883 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact882 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact884 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact883 fact143 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact885 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact886 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact887 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ _ fact885 fact886 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact888 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact887 fact153 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact889 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact890 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact891 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact890 fact310 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact892 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1813 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1814 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact162 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact893 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1817 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  propLogic26 _ _ fact100 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact894 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1820 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1821 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic44 _ _ _ fact746 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact895 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact882 fact142 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact896 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact897 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1828 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1829 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic23 _ _ _ fact896 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact898 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1832 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1833 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic46 _ _ _ _ _ fact180 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact899 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1836 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  propLogic26 _ _ fact184 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact900 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1839 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1840 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact189 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact901 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact902 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact901 fact319 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact903 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic5 _ _ fact889 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact904 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact903 fact202 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact905 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic10 _ _ _ fact889 fact201 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact906 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1853 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1854 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact762 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact907 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1857 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1858 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic46 _ _ _ _ _ fact188 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact908 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1861 : Nonempty TopologyByExample.TwoLimitSequence := condition871
  have _h1862 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition102
  propLogic18 _ _ _ fact766 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact909 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact910 : T2Space ℝ :=
  propLogic4 _ _ fact909 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact911 : T1Space ℝ :=
  propLogic5 _ _ fact910 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact912 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact913 : PreconnectedSpace ℝ :=
  propLogic5 _ _ fact912 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact914 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition915 : Nonempty ℝ := by
  have h1873 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1873
theorem fact916 : ¬(Subsingleton ℝ) :=
  have _h1874 : Nonempty ℝ := condition915
  propLogic1 _ _ fact914 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact917 : ¬(DiscreteTopology ℝ) :=
  propLogic61 _ _ _ fact913 fact916 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact918 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic12 _ _ _ fact911 fact917 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact919 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact920 : TopologyByExample.KCSpace ℝ :=
  propLogic5 _ _ fact910 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact921 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact922 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact923 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic32 _ _ _ fact913 fact922 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact924 : ¬(PrespectralSpace ℝ) :=
  propLogic0 _ _ _ fact920 fact923 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact925 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact926 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact927 : BaireSpace ℝ :=
  propLogic5 _ _ fact926 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact928 : TopologyByExample.TDSpace ℝ :=
  propLogic5 _ _ fact911 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact929 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic7 _ _ _ fact928 fact918 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact930 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact931 : LocallyCompactSpace ℝ :=
  propLogic33 _ _ _ fact913 fact930 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact932 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic5 _ _ fact931 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact933 : ¬(Countable ℝ) :=
  propLogic61 _ _ _ fact919 fact916 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact934 : TopologyByExample.DSpace ℝ :=
  propLogic5 _ _ fact911 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact935 : ¬(Finite ℝ) :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact936 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact930 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact937 : FirstCountableTopology ℝ :=
  propLogic5 _ _ fact936 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact938 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact939 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic7 _ _ _ fact928 fact918 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact940 : TopologyByExample.SoberSpace ℝ :=
  propLogic5 _ _ fact910 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact941 : T0Space ℝ :=
  propLogic5 _ _ fact911 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact942 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact943 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact944 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact945 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact946 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact947 : BaireSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instBaireSpace
theorem fact948 : TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace :=
  propLogic5 _ _ fact637 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.SpecRealSpace)))
theorem fact949 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact950 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact943 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact951 : ¬(TotallySeparatedSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SpecRealSpace)))
theorem fact952 : ¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic40 _ _ _ fact660 fact951 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SpecRealSpace)))
theorem fact953 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact768 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact954 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact953 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact955 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact956 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact954 fact955 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact957 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact789 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact958 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact959 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact960 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact959 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact961 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact793 fact960 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact962 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact795 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact963 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact964 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact963 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact965 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact788 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact966 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact967 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact968 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic7 _ _ _ fact966 fact967 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact969 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact968 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact970 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact778 fact959 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact971 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact807 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact972 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic33 _ _ _ fact785 fact798 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact973 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact974 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact972 fact973 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact975 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact811 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact976 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact977 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic45 _ _ _ fact976 fact963 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact978 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact977 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact979 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact978 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact980 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact816 fact976 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact981 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact982 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact981 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact983 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact981 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact984 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact983 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact985 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact977 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact986 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact987 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic40 _ _ _ fact976 fact986 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact988 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact987 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact989 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact537 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact990 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact541 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact991 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact992 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic24 _ _ _ fact954 fact991 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact993 : ¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact540 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact994 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact789 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact995 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic24 _ _ _ fact793 fact556 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact996 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact795 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact997 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact788 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact998 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic24 _ _ _ fact802 fact560 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact999 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1000 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic7 _ _ _ fact544 fact999 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1001 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact1000 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1002 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic24 _ _ _ fact778 fact546 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact807 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1004 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1005 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic24 _ _ _ fact972 fact1004 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1006 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic23 _ _ _ fact811 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1007 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact536 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1008 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic24 _ _ _ fact816 fact535 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1009 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact536 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1010 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact1009 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1011 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact1009 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1012 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact1011 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1013 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact1011 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1014 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic40 _ _ _ fact535 fact1013 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1015 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic18 _ _ _ fact1014 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1016 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact537 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1017 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact541 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1018 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact1019 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1018 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1020 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1019 fact991 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1021 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact540 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1022 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact1023 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1022 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1024 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1023 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1025 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1024 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1026 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact1027 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1028 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1029 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1028 fact545 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1030 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1031 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic5 _ _ fact1030 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1032 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1031 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1033 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1024 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1034 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1033 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1035 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1036 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1035 fact560 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1037 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1038 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1039 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1040 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact1037 fact1039 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1041 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic61 _ _ _ fact1028 fact1040 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1042 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1041 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1043 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1030 fact546 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1044 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1024 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1044 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1046 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1047 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1048 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact1046 fact1047 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1049 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1048 fact1004 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1050 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1051 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact1050 fact1035 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1052 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1051 fact559 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1053 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic25 _ _ _ fact536 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1054 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact1018 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1055 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic62 _ _ _ fact1054 fact535 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1056 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1057 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1058 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact1037 fact1057 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1059 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic52 _ _ _ fact1018 fact1058 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1060 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1061 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1062 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact1037 fact1050 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1063 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic39 _ _ _ fact1062 fact1038 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1064 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic45 _ _ _ fact1061 fact1063 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1065 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1064 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1066 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic17 _ _ _ fact1040 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1067 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact109 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1068 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact113 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1069 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1070 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2126 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1071 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2128
theorem fact1072 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2127 : Nonempty TopologyByExample.KhalimskyLine := condition1070
  have _h2129 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1071
  propLogic63 _ _ _ _ _ fact1069 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1073 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact1072 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1074 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2134 : Nonempty TopologyByExample.KhalimskyLine := condition1070
  have _h2135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1071
  propLogic17 _ _ _ fact1024 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1075 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact1074 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1076 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1077 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact1076 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1078 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ fact1077 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1079 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact1031 fact1078 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1080 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact1079 fact147 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1081 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1082 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact1050 fact1081 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1083 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact1082 fact155 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1084 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact159 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1085 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact166 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1086 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact1030 fact1077 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1087 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact1086 fact173 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2160 : Nonempty TopologyByExample.KhalimskyLine := condition1070
  have _h2161 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1071
  propLogic17 _ _ _ fact1044 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1089 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ _ fact1088 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact181 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1091 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact185 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1092 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact190 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1093 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1094 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic9 _ _ _ fact1054 fact1093 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1095 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact1094 fact204 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact209 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1097 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1098 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact1097 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1099 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1100 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic33 _ _ _ fact1097 fact1099 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1101 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact1100 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1102 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic9 _ _ _ fact1098 fact1101 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1103 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic24 _ _ _ fact954 fact1102 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1104 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact991 fact955 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1105 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1103 fact1104 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1106 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact780 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact1107 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1108 : TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic24 _ _ _ fact1106 fact1107 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1109 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic5 _ _ fact544 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1110 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1111 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact1109 fact1110 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1112 : TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1108 fact1111 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1113 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact963 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1114 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic18 _ _ _ fact1113 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1115 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1116 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic5 _ _ fact1115 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1117 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic24 _ _ _ fact802 fact1116 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1118 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact958 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1119 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact560 fact1118 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1120 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1117 fact1119 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1121 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic33 _ _ _ fact1097 fact1099 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1122 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic24 _ _ _ fact972 fact1121 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1123 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact1004 fact973 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1124 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1122 fact1123 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1125 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic23 _ _ _ fact811 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1126 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic23 _ _ _ fact1125 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1127 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact978 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1128 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic18 _ _ _ fact1127 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1129 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1130 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic24 _ _ _ fact816 fact1129 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1131 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact535 fact976 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1132 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1130 fact1131 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1133 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact977 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1134 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic18 _ _ _ fact1133 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1135 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact537 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1136 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact541 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1137 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact540 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1138 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1139 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact553 fact1138 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1140 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1141 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact545 fact1140 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1142 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact556 fact960 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1143 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact967 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1144 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact968 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1145 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact546 fact959 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1146 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1147 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic33 _ _ _ fact1146 fact1118 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1148 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic24 _ _ _ fact559 fact1147 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1149 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic23 _ _ _ fact536 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1150 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact981 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1151 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact983 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1152 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact987 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1153 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
theorem fact1154 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1153 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1155 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
theorem fact1156 : T2Space TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1155 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
theorem fact1157 : T1Space TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
theorem fact1158 : TopologyByExample.TDSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1157 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ThomasPlank)))
theorem fact1159 : ¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact1158 fact1154 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1160 : ¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1159 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1161 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.scatteredSpace
theorem fact1162 : BaireSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1161 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ThomasPlank)))
theorem fact1163 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
theorem fact1164 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1165 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1166 : TotallyDisconnectedSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1155 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThomasPlank)))
theorem fact1167 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
theorem fact1168 : ZeroDimensionalSpace TopologyByExample.ThomasPlank :=
  propLogic64 _ _ _ _ fact1156 fact1166 fact1167 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
theorem fact1169 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ _ fact1156 fact1167 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
theorem fact1170 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic9 _ _ _ fact1169 fact1167 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1171 : PrespectralSpace TopologyByExample.ThomasPlank :=
  propLogic10 _ _ _ fact1168 fact1170 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
theorem fact1172 : TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1170 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ThomasPlank)))
theorem fact1173 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ThomasPlank.not_countableChainCondition
theorem fact1174 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1173 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ThomasPlank)))
theorem fact1175 : ¬(Countable TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1176 : TopologyByExample.DSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1157 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ThomasPlank)))
theorem fact1177 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact1158 fact1154 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
theorem fact1178 : ¬(SecondCountableTopology TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ fact1153 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
theorem fact1179 : TopologyByExample.SoberSpace TopologyByExample.ThomasPlank :=
  propLogic5 _ _ fact1156 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ThomasPlank)))
theorem fact1180 : T0Space TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact1161 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasPlank)))
theorem fact1181 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact1182 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic47 _ _ _ _ fact1129 fact1115 fact1181 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1183 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact1184 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1183 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1185 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1186 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic5 _ _ fact1098 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1187 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact1188 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1187 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1189 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1188 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1190 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1189 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
theorem fact1192 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1188 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1193 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic34 _ _ _ fact1098 fact1183 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
