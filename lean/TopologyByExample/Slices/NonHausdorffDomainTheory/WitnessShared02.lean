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
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact1 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact2 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact3 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact4 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact5 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact6 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact7 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact8 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact9 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact10 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact13 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact14 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact15 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact16 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact18 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact20 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic72 _ _ _ _ fact7 fact11 fact17 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic7 _ _ _ fact22 fact24 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact27 : ¬(Subsingleton Bool) :=
  have h39 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h39
  (by
    let X := Bool
    let h_nontrivial := h39
    exact (not_subsingleton X))
theorem fact28 : ¬(PreconnectedSpace Bool) :=
  propLogic5 _ _ _ fact26 fact27 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact29 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact30 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic64 _ _ _ fact29 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact31 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact32 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact33 : T2Space Bool :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact34 : T1Space Bool :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact35 : T1Space (ℕ → Bool) :=
  propLogic19 _ _ fact34 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact36 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact37 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic11 _ _ _ fact36 fact31 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact38 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact39 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic19 _ _ fact39 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact41 : BaireSpace (ℕ → Bool) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact42 : T2Space (ℕ → Bool) :=
  propLogic19 _ _ fact33 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact43 : TopologyByExample.KCSpace (ℕ → Bool) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → Bool)))
theorem fact44 : TopologyByExample.CoherentSpace (ℕ → Bool) :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → Bool)))
theorem fact45 : Finite Bool :=
  have h73 : Finite Bool := inferInstance
  let : Finite Bool := h73
  (by
    let X := Bool
    let h_finite := h73
    exact (inferInstance))
theorem fact46 : CompactSpace Bool :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact47 : CompactSpace (ℕ → Bool) :=
  propLogic19 _ _ fact46 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact48 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact49 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic19 _ _ fact48 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact50 : RegularSpace Bool :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact51 : RegularSpace (ℕ → Bool) :=
  propLogic19 _ _ fact50 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact52 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic65 _ _ fact46 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact53 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic17 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact54 : PrespectralSpace (ℕ → Bool) :=
  propLogic28 _ _ _ fact49 fact53 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact55 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact56 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact57 : TopologyByExample.DSpace (ℕ → Bool) :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → Bool)))
theorem fact58 : ¬(Finite (ℕ → Bool)) :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact59 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact60 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact61 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact62 : FirstCountableTopology (ℕ → Bool) :=
  propLogic19 _ _ fact61 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact63 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact64 : T0Space Bool :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact65 : T0Space (ℕ → Bool) :=
  propLogic19 _ _ fact64 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact66 : SecondCountableTopology (ℕ → Bool) :=
  propLogic19 _ _ fact60 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact67 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic66 _ _ _ _ fact65 fact66 fact56 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact68 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic11 _ _ _ fact36 fact31 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact69 : TopologyByExample.SoberSpace (ℕ → Bool) :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → Bool)))
theorem fact70 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → Bool)))
theorem fact71 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact72 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact73 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact74 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic22 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact75 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact76 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact77 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact78 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact77 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact79 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact80 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact81 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic17 _ _ _ fact78 fact80 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact82 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact83 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact84 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact85 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact86 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact87 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact88 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact89 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact90 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact91 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact92 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact93 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact94 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact95 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact96 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact97 : T2Space Circle :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact98 : T1Space Circle :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact99 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact100 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact101 : ¬(AlexandrovDiscrete Circle) :=
  propLogic22 _ _ _ fact98 fact100 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact102 : TopologyByExample.KCSpace Circle :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact103 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact104 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic87 _ _ _ _ _ fact103 fact97 fact96 fact99 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact105 : ¬(PrespectralSpace Circle) :=
  propLogic5 _ _ _ fact102 fact104 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact106 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact107 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact108 : RegularSpace Circle :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact109 : BaireSpace Circle :=
  propLogic17 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact110 : TopologyByExample.TDSpace Circle :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact111 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic11 _ _ _ fact110 fact101 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact112 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact113 : LocallyCompactSpace Circle :=
  propLogic40 _ _ _ fact112 fact103 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact114 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact115 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact116 : ¬(Countable Circle) :=
  propLogic88 _ _ _ fact100 fact115 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact117 : TopologyByExample.DSpace Circle :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact118 : FirstCountableTopology Circle :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact119 : TopologicalSpace.SeparableSpace Circle :=
  propLogic40 _ _ _ fact112 fact103 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact120 : T0Space Circle :=
  propLogic40 _ _ _ fact119 fact115 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact121 : SecondCountableTopology Circle :=
  propLogic36 _ _ _ fact96 fact119 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact122 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic66 _ _ _ _ fact120 fact121 fact116 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact123 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic11 _ _ _ fact110 fact101 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact124 : TopologyByExample.SoberSpace Circle :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact125 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact126 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact127 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact128 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic10 _ _ _ fact126 fact127 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact129 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic56 _ _ _ fact128 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact130 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic14 _ _ fact129 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition131 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h206 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition132 : Nonempty TopologyByExample.NatUpperSpace := by
  have h208 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h208
theorem fact133 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h207 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h209 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact3 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact134 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact133 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact135 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact134 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact136 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact135 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact137 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact138 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h221 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact2 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact139 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact138 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact140 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact139 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact141 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact140 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact142 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition143 : Nonempty TopologyByExample.KhalimskyLine := by
  have h230 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition144 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h232
theorem fact145 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h231 : Nonempty TopologyByExample.KhalimskyLine := condition143
  have _h233 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition144
  propLogic53 _ _ _ _ _ fact142 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact146 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ _ fact145 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact147 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact146 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact148 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact147 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact149 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact150 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact151 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact152 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h246 : Nonempty TopologyByExample.KhalimskyLine := condition143
  have _h247 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition144
  propLogic12 _ _ _ fact151 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact153 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ _ fact152 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact154 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact153 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact155 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact154 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact156 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact157 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact158 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact159 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact160 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact161 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact162 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact163 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact164 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact163 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact165 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact166 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic17 _ _ _ fact162 fact165 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact167 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact168 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact169 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact170 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact10 fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact171 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact166 fact170 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact172 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact159 fact171 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact173 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact172 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact174 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact175 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact176 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact177 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic17 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact178 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact179 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact11 fact178 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact180 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact177 fact179 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact181 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact174 fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact182 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact181 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact183 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact184 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h294 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h295 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic27 _ _ _ fact183 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact185 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact184 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact186 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact185 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact187 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact186 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact188 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact189 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic56 _ _ _ fact188 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact190 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact189 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact191 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h308 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic23 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact192 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact191 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact193 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact192 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact194 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact193 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition195 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h315 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition196 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h316 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  let : Nonempty TopologyByExample.NatTopScottSpace := h316
  have h314 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h314
theorem fact197 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h317 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition196
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact198 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic17 _ _ _ fact161 fact164 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact199 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact9 fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact200 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact198 fact199 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact201 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact158 fact200 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact202 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact203 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact204 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h335 : Nonempty TopologyByExample.KhalimskyLine := condition143
  have _h336 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition144
  propLogic12 _ _ _ fact203 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact205 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ _ fact204 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact206 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact207 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact206 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact208 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h345 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h346 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic55 _ _ _ _ _ fact18 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact208 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact210 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact209 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact211 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic25 _ _ _ fact210 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact212 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h355 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic23 _ _ fact19 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact213 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact212 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact214 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact213 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact215 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact214 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact216 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h364 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h365 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact217 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact216 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact218 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact217 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact219 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact218 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact220 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic56 _ _ _ fact127 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact221 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact220 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact222 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact223 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact224 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact225 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic17 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact226 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact227 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact22 fact226 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact228 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact225 fact227 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact229 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic59 _ _ _ fact126 fact228 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact230 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact229 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact231 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h387 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition196
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact232 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h390 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition196
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact233 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h396 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h397 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic55 _ _ _ _ _ fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact234 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact233 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact235 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic58 _ _ _ fact234 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact236 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact235 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact237 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h403 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition196
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact238 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact239 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact240 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact241 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic17 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact242 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact241 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact243 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact244 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact245 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact246 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact247 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact248 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact249 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact250 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h430 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h430
  have h431 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h430
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h431
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h430
    let h_infinite := h431
    exact (Infinite.not_finite))
theorem fact251 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact238 fact250 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact252 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact242 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact253 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact254 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact255 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic17 _ _ _ fact253 fact254 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact256 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact257 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h444 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h444
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h444
    exact (not_countable))
theorem fact258 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact259 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact260 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact262 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact238 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact263 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic33 _ _ _ fact245 fact259 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact264 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ _ fact262 fact257 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact265 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact266 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact267 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact266 fact241 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact268 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact269 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact270 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h469 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h469
  have h470 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h469
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h470
  have h471 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h469
    let h_nontrivial := h470
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h471
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h469
    let h_nontrivial := h470
    let h_nonempty := h471
    exact (inferInstance))
theorem fact271 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact272 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact273 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact274 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact275 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact276 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact277 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact278 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact279 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact280 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact281 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact282 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact283 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact284 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h495 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h495
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h495
    exact (not_countable))
theorem fact285 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact286 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ fact270 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact287 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact288 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact269 fact286 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact289 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact290 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact291 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact274 fact285 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact292 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact272 fact284 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact293 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact274 fact285 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact294 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact295 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact294 fact269 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact296 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35 _ _ _ _ _ fact275 fact272 fact287 fact284 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact297 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact298 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact299 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact300 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact301 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact302 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact303 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact304 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact305 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact306 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact307 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact308 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact309 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact310 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact311 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact305 fact310 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact312 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic83 _ _ _ fact304 fact311 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact313 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact305 fact175 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact314 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic39 _ _ _ fact313 fact309 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact315 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact316 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact302 fact306 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact317 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact175 fact308 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact318 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic33 _ _ _ fact302 fact306 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact319 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact320 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ _ fact223 fact160 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact321 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact305 fact319 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact322 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic77 _ _ _ fact222 fact321 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact323 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact315 fact314 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact324 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact318 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact325 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact326 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h567 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h566 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact325 h567
    exact h566
theorem fact327 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact328 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact329 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact330 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact331 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic22 _ _ _ fact327 fact330 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact332 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact333 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact334 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact335 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact328 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact336 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic32 _ _ _ fact334 fact335 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact337 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ _ fact332 fact336 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact338 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact339 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact340 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact341 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact342 : RegularSpace TopologyByExample.LongRay :=
  propLogic17 _ _ _ fact326 fact341 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact343 : BaireSpace TopologyByExample.LongRay :=
  propLogic17 _ _ _ fact340 fact342 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
theorem fact344 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact345 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact344 fact331 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact346 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact347 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact348 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic17 _ _ _ fact342 fact341 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact349 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact350 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact351 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact350 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact352 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact353 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
theorem fact354 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact355 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact356 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact347 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact357 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact344 fact331 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact358 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact359 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
theorem fact360 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact327 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact361 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
theorem fact362 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact363 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact364 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact365 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact366 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact367 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact368 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact369 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact366 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact370 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact371 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact370 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact372 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact373 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact374 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact375 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact376 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic11 _ _ _ fact366 fact374 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact377 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact378 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic33 _ _ _ fact372 fact375 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact379 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact380 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic26 _ _ _ fact379 fact373 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact381 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact382 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ _ fact379 fact362 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact383 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact384 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact385 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact386 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic7 _ _ _ fact379 fact385 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact387 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact388 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact387 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact389 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact390 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact389 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact391 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact392 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact393 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact394 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact395 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact396 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic11 _ _ _ fact391 fact395 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact397 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic33 _ _ _ fact390 fact394 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact398 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact387 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact399 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic33 _ _ _ fact390 fact394 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact400 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact401 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact402 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact403 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact402 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact404 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact405 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact399 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact406 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic7 _ _ _ fact401 fact404 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact407 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact1 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact408 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact3 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact409 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact4 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact410 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact2 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact411 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact6 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact412 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact8 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact413 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact10 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact414 : Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact11 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact415 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact13 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact416 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact14 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact417 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact418 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h703 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact419 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact9 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact420 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact18 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact421 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact19 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact422 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact20 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact423 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact21 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact424 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic19 _ _ fact22 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact425 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h718 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact426 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h721 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact427 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ fact15 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact428 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h726 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact429 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact430 : T2Space ℝ :=
  propLogic3 _ _ fact429 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact431 : T1Space ℝ :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact432 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact433 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact432 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact434 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition435 : Nonempty ℝ := by
  have h738 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h738
theorem fact436 : ¬(Subsingleton ℝ) :=
  have _h739 : Nonempty ℝ := condition435
  propLogic2 _ _ fact434 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact437 : ¬(DiscreteTopology ℝ) :=
  propLogic83 _ _ _ fact433 fact436 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact438 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic22 _ _ _ fact431 fact437 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact439 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h743 : Nonempty ℝ := condition435
  have _h744 : Nonempty ℝ := condition435
  propLogic89 _ _ fact438 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact440 : TopologyByExample.KCSpace ℝ :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact441 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact442 : ¬(IndiscreteTopology ℝ) :=
  propLogic2 _ _ fact441 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact443 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic32 _ _ _ fact433 fact442 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact444 : ¬(PrespectralSpace ℝ) :=
  propLogic5 _ _ _ fact440 fact443 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact445 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact446 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h757 : Nonempty ℝ := condition435
  have _h758 : Nonempty ℝ := condition435
  propLogic89 _ _ fact445 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact447 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact448 : BaireSpace ℝ :=
  propLogic0 _ _ fact447 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact449 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact450 : LocallyCompactSpace ℝ :=
  propLogic33 _ _ _ fact433 fact449 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact451 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic3 _ _ fact440 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact452 : BaireSpace (ℝ × ℝ) :=
  have _h767 : Nonempty ℝ := condition435
  have _h768 : Nonempty ℝ := condition435
  propLogic90 _ _ _ _ _ fact448 fact450 fact451 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact453 : TopologyByExample.TDSpace ℝ :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact454 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic11 _ _ _ fact453 fact438 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact455 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h775 : Nonempty ℝ := condition435
  have _h776 : Nonempty ℝ := condition435
  propLogic89 _ _ fact454 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact456 : T2Space (ℝ × ℝ) :=
  propLogic91 _ _ fact430 fact430 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact457 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact456 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact458 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact459 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h785 : Nonempty ℝ := condition435
  have _h786 : Nonempty ℝ := condition435
  propLogic89 _ _ fact441 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact460 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h789 : Nonempty ℝ := condition435
  have _h790 : Nonempty ℝ := condition435
  propLogic89 _ _ fact444 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact461 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic0 _ _ fact450 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact462 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic91 _ _ fact461 fact461 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact463 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact464 : ¬(Countable ℝ) :=
  propLogic83 _ _ _ fact463 fact436 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact465 : ¬(Countable (ℝ × ℝ)) :=
  have _h799 : Nonempty ℝ := condition435
  have _h800 : Nonempty ℝ := condition435
  propLogic89 _ _ fact464 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact466 : TopologyByExample.DSpace ℝ :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact467 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic91 _ _ fact466 fact466 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact468 : ¬(Finite ℝ) :=
  propLogic2 _ _ fact441 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact469 : ¬(Finite (ℝ × ℝ)) :=
  have _h809 : Nonempty ℝ := condition435
  have _h810 : Nonempty ℝ := condition435
  propLogic89 _ _ fact468 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact470 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact471 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact472 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic91 _ _ fact471 fact471 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact473 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic91 _ _ fact450 fact450 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact474 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic2 _ _ fact441 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact475 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h823 : Nonempty ℝ := condition435
  have _h824 : Nonempty ℝ := condition435
  propLogic89 _ _ fact474 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact476 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic11 _ _ _ fact453 fact438 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h829 : Nonempty ℝ := condition435
  have _h830 : Nonempty ℝ := condition435
  propLogic92 _ _ _ fact476 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact478 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic91 _ _ fact470 fact470 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact479 : TopologyByExample.SoberSpace ℝ :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact480 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic91 _ _ fact479 fact479 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact481 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic91 _ _ fact453 fact453 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact482 : T0Space ℝ :=
  propLogic0 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact483 : T0Space (ℝ × ℝ) :=
  propLogic91 _ _ fact482 fact482 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact484 : T1Space (ℝ × ℝ) :=
  propLogic91 _ _ fact431 fact431 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact485 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact480 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact486 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h849 : Nonempty ℝ := condition435
  have _h850 : Nonempty ℝ := condition435
  propLogic89 _ _ fact443 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition487 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h854 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h854
theorem fact488 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h853 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h855 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic52 _ _ _ _ _ _ _ fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact489 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h858 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h859 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic53 _ _ _ _ _ fact82 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact490 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact8 fact77 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact491 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact10 fact84 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact492 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact13 fact86 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact493 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h868 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic23 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact494 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h871 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h872 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic61 _ _ _ fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact495 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact9 fact78 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact496 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h877 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h878 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic12 _ _ _ fact20 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact497 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact21 fact93 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact498 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact22 fact94 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact499 : T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic17 _ _ _ fact12 fact71 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact500 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h887 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h888 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic12 _ _ _ fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact501 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h891 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h892 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic55 _ _ _ _ _ fact15 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact502 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h895 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h896 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition487
  propLogic12 _ _ _ fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact503 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h899 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h900 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact504 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h903 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h904 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic52 _ _ _ _ _ _ _ fact4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact505 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact506 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact5 fact505 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact507 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact506 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact508 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact509 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact7 fact508 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact510 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h915 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h916 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact14 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact511 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h919 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h920 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic61 _ _ _ fact16 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact512 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ _ fact226 fact167 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact513 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact21 fact512 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact514 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact515 : ¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h927 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h928 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic27 _ _ _ fact514 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact516 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h931 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h932 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact23 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact517 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h935 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition131
  have _h936 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact25 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact518 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact519 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact518 fact167 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact520 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact521 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact522 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact520 fact521 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact523 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition524 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h949 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h950 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h949
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h950
  have h948 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h949
    let h_nonempty := h950
    exact (inferInstance))
  exact h948
theorem fact525 : ¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h951 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h952 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic63 _ _ _ _ _ _ _ fact523 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact526 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact520 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact527 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact521 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact528 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact526 fact527 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact529 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact530 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact529 fact505 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact531 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
theorem fact532 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h966 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h966
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact533 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact532 fact508 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact534 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact535 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact536 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact534 fact535 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact537 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact538 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact539 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact538 fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact540 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h983 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h983
  have h984 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h983
    let h_countable_bounded := h984
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact541 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact540 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact542 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h986 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h987 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact541 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact543 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact544 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h990 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h991 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact543 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact545 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact546 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact547 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h996 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h997 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact546 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact548 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact549 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact550 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact548 fact549 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact551 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact552 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact551 fact543 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact553 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact554 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1011 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1012 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic61 _ _ _ fact553 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact555 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact537 fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact556 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1017 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1018 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic55 _ _ _ _ _ fact545 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact557 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact540 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact558 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1023 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic23 _ _ fact557 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact559 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact560 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1028 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1029 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact559 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact561 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ _ fact551 fact518 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact562 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact561 fact512 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact563 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact551 fact226 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact564 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact565 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1040 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1041 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact564 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact566 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact564 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact567 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1046 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1047 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact566 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact568 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1050 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1051 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic55 _ _ _ _ _ fact552 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact569 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact570 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact569 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact571 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact572 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact557 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact573 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ _ fact571 fact572 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact574 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact573 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact575 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) :=
  have _h1065 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1066 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact574 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact576 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact577 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact578 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic10 _ _ _ fact576 fact577 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition579 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h1072 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h1072
theorem fact580 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1071 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1073 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic27 _ _ _ fact578 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact581 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact582 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact581 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact583 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1078 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1079 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic27 _ _ _ fact582 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact584 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1083 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1083
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact585 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact586 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact585 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact587 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact588 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact589 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact588 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact590 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h1090 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1091 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic60 _ _ _ _ _ _ _ fact584 fact587 fact589 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact591 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1094 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1095 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic27 _ _ _ fact581 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact592 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact529 fact585 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact593 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic0 _ _ fact592 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact594 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact585 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact595 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact532 fact594 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact596 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact534 fact586 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact597 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact587 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact598 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact538 fact597 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact599 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1112 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1113 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic12 _ _ _ fact543 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact600 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact601 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact602 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact548 fact601 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact603 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact537 fact587 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact604 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1122 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1123 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic55 _ _ _ _ _ fact545 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact605 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1126 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1127 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic12 _ _ _ fact559 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact606 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1130 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1131 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic27 _ _ _ fact577 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact607 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic17 _ _ _ fact551 fact576 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact608 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1136 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition524
  have _h1137 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition579
  propLogic55 _ _ _ _ _ fact552 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact609 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1143 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1143
  (by
    let X := ℕ
    let h_infinite := h1143
    exact (inferInstance))
theorem fact610 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1145 : Countable ℕ := inferInstance
  let : Countable ℕ := h1145
  have h1146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1146
  (by
    let X := ℕ
    let h_countable := h1145
    let h_infinite := h1146
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact611 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic77 _ _ _ fact609 fact610 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact612 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact611 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition613 : Nonempty (CofiniteTopology ℕ) := by
  have h1150 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1150
  have h1149 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1150
    exact (inferInstance))
  exact h1149
theorem fact614 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1151 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1152 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact612 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact615 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact616 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact617 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact618 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact619 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic39 _ _ _ fact616 fact618 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact620 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact619 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact621 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1164 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1165 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact620 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact622 : Countable (CofiniteTopology ℕ) :=
  have h1171 : Countable ℕ := inferInstance
  let : Countable ℕ := h1171
  (by
    let X := ℕ
    let h_countable := h1171
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact623 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1173 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1173
  (by
    let X := ℕ
    let h_infinite := h1173
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact624 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic51 _ _ _ _ fact622 fact615 fact623 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact625 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1175 : Nonempty (CofiniteTopology ℕ) := condition613
  propLogic1 _ _ fact624 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact626 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1177 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1178 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic52 _ _ _ _ _ _ _ fact625 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact627 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1181 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1182 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact619 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact628 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact629 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact630 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact628 fact629 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact631 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic0 _ _ fact630 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact632 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact633 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact629 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact634 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact632 fact633 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact635 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact628 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact636 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact637 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact635 fact636 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact638 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact635 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact639 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact640 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact639 fact159 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact641 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact622 fact174 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact642 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact643 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact616 fact642 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact644 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact645 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact644 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact646 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact647 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1214 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1215 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact646 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact648 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1220 : Countable ℕ := inferInstance
  let : Countable ℕ := h1220
  (by
    let X := ℕ
    let h_countable := h1220
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact649 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact648 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact650 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic40 _ _ _ fact174 fact157 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact651 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact650 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact652 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact649 fact651 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact653 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact654 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1230 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1231 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic61 _ _ _ fact653 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact655 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact638 fact158 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact656 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic11 _ _ _ fact656 fact612 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact658 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1240 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1241 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic55 _ _ _ _ _ fact657 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact659 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact648 fact650 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact660 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1246 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1247 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact618 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact661 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1250 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1251 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic27 _ _ _ fact127 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact662 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact615 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact663 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic17 _ _ _ fact662 fact126 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact664 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact665 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1260 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1261 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic27 _ _ _ fact664 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact666 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1265 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1265
  (by
    let X := ℕ
    let h_infinite := h1265
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact667 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1266 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1267 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact666 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact668 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1270 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1271 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic55 _ _ _ _ _ fact617 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact669 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact670 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1275 : Nonempty (CofiniteTopology ℕ) := condition613
  propLogic86 _ _ _ _ _ _ fact632 fact648 fact615 fact623 fact669 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact671 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1277 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1278 : Nonempty TopologyByExample.NatTopScottSpace := condition195
  propLogic12 _ _ _ fact670 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact672 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1281 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1282 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact612 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact673 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1285 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1286 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact620 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact674 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1289 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1290 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic52 _ _ _ _ _ _ _ fact625 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact675 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1293 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1294 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact619 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact676 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact628 fact505 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact677 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic0 _ _ fact676 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact678 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact632 fact508 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact679 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact635 fact535 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact680 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact639 fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact681 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact622 fact178 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact682 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1309 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1310 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic27 _ _ _ fact183 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact683 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact649 fact549 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact684 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact638 fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact685 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1317 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1318 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic55 _ _ _ _ _ fact657 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact686 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic33 _ _ _ fact178 fact549 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact687 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact648 fact686 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact688 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1325 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1326 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic12 _ _ _ fact618 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact689 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact656 fact512 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact690 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic17 _ _ _ fact662 fact226 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact691 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1333 : Nonempty (CofiniteTopology ℕ) := condition613
  have _h1334 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic55 _ _ _ _ _ fact617 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact692 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1339 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1340 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1339
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1340
  (by
    let X := ℝ
    let h_continuum := h1339
    let h_uncountable := h1340
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact693 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact692 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition694 : Nonempty (CofiniteTopology ℝ) := by
  have h1343 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1344 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1343
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1344
  have h1345 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1343
    let h_uncountable := h1344
    exact (inferInstance))
  let : Infinite ℝ := h1345
  have h1342 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1343
    let h_uncountable := h1344
    let h_infinite := h1345
    exact (inferInstance))
  exact h1342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition695 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1347 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1347
theorem fact696 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1346 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1348 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact693 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact697 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact698 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact700 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact701 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic39 _ _ _ fact698 fact700 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact702 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact701 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact703 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1360 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1361 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact702 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact704 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact705 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact706 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact705 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact707 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact708 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact709 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact708 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact710 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have _h1370 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1371 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic60 _ _ _ _ _ _ _ fact704 fact707 fact709 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact711 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1374 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1375 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact701 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact712 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact713 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact712 fact705 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact714 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact715 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact716 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact705 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact717 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact715 fact716 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact718 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact712 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact719 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact718 fact706 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact720 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact718 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact721 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact720 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact722 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact707 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact723 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact721 fact722 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact724 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1401 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1402 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1401
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1402
  (by
    let X := ℝ
    let h_continuum := h1401
    let h_uncountable := h1402
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact725 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1404 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1405 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1404
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1405
  have h1406 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1404
    let h_uncountable := h1405
    exact (inferInstance))
  let : Infinite ℝ := h1406
  (by
    let X := ℝ
    let h_continuum := h1404
    let h_uncountable := h1405
    let h_infinite := h1406
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact726 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic50 _ _ _ _ fact697 fact724 fact725 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact727 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1408 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1409 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact726 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact728 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact729 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic17 _ _ _ fact728 fact709 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact730 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact698 fact729 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact731 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact692 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact732 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact733 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1420 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1421 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact732 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact734 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1424 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic23 _ _ fact692 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact735 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact736 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1429 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1430 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic61 _ _ _ fact735 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact737 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact720 fact707 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact738 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact738 fact693 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact740 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1439 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1440 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic55 _ _ _ _ _ fact739 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact741 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1443 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic23 _ _ fact731 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact742 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1446 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1447 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact700 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact743 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact744 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1450 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1451 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic27 _ _ _ fact743 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact745 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact746 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic17 _ _ _ fact745 fact728 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact747 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact748 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1460 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1461 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic27 _ _ _ fact747 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact749 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1465 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1466 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1465
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1466
  have h1467 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1465
    let h_uncountable := h1466
    exact (inferInstance))
  let : Infinite ℝ := h1467
  (by
    let X := ℝ
    let h_continuum := h1465
    let h_uncountable := h1466
    let h_infinite := h1467
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact750 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1468 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1469 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact749 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact751 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1472 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1473 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic55 _ _ _ _ _ fact699 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact752 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact749 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact753 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact745 fact752 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact754 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1480 : Nonempty (CofiniteTopology ℝ) := condition694
  have _h1481 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic12 _ _ _ fact753 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact755 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact756 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact757 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact756 fact242 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact758 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact759 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact758 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition760 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1490 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition761 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1493 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1493
  have h1494 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1493
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1494
  have h1492 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1493
    let h_infinite := h1494
    exact (inferInstance))
  exact h1492
theorem fact762 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1491 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1495 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic60 _ _ _ _ _ _ _ fact759 fact255 fact268 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact763 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact764 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact763 fact245 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact765 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact766 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1502 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1503 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic74 _ _ _ _ _ fact765 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact767 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1506 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1507 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic27 _ _ _ fact251 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact768 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact756 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact769 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact768 fact252 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact770 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact771 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact770 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact772 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact771 fact256 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact773 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1520 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1521 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic27 _ _ _ fact257 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact774 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact775 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact774 fact259 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact776 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1526 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1527 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic27 _ _ _ fact250 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact777 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact755 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact778 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact777 fact260 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact779 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact765 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact780 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1536 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1537 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic61 _ _ _ fact779 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact781 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact770 fact255 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact782 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1542 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1543 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic27 _ _ _ fact261 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact783 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic33 _ _ _ fact764 fact775 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact784 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1548 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  propLogic23 _ _ fact264 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact785 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact763 fact774 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact786 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact785 fact265 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact787 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact788 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact787 fact266 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact789 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact790 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact791 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact792 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact793 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic72 _ _ _ _ fact789 fact790 fact792 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact794 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1563 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1564 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic12 _ _ _ fact793 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact795 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact779 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact796 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1569 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1570 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic12 _ _ _ fact795 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact797 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact786 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact798 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact799 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact798 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact800 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic32 _ _ _ fact799 fact792 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact801 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1579 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1580 : Nonempty (WithDiscreteTopology ℝ) := condition761
  propLogic12 _ _ _ fact800 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact802 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact803 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact804 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact805 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic73 _ _ _ _ fact802 fact803 fact804 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition806 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h1586 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h1586
theorem fact807 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1585 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1587 : Nonempty TopologyByExample.PowerNatScottSpace := condition806
  propLogic27 _ _ _ fact805 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact808 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact809 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact808 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact810 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact763 fact809 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact811 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1594 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1595 : Nonempty TopologyByExample.PowerNatScottSpace := condition806
  propLogic74 _ _ _ _ _ fact765 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact812 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact813 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact814 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact812 fact813 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact815 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact808 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact816 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact768 fact815 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact817 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact809 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact818 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact819 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact771 fact818 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact820 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1610 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1611 : Nonempty TopologyByExample.PowerNatScottSpace := condition806
  propLogic27 _ _ _ fact804 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact821 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact822 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact774 fact821 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact823 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact803 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact824 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact777 fact823 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact825 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact770 fact817 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact826 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact765 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact827 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1624 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1625 : Nonempty TopologyByExample.PowerNatScottSpace := condition806
  propLogic12 _ _ _ fact826 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact828 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic33 _ _ _ fact810 fact822 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact829 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact789 fact777 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact830 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact829 fact803 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact831 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact832 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1634 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h1635 : Nonempty TopologyByExample.PowerNatScottSpace := condition806
  propLogic27 _ _ _ fact831 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact833 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic17 _ _ _ fact787 fact802 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact834 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact835 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact834 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact836 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic1 _ _ fact835 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition837 : Nonempty TopologyByExample.Telophase := by
  have h1644 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1644
theorem fact838 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1645 : Nonempty TopologyByExample.Telophase := condition837
  have _h1646 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact836 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact839 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1649 : Nonempty TopologyByExample.Telophase := condition837
  have _h1650 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact835 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact840 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1653 : Nonempty TopologyByExample.Telophase := condition837
  have _h1654 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic69 _ _ _ _ _ _ _ fact523 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact841 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact842 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact841 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact843 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic11 _ _ _ fact842 fact836 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact844 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1661 : Nonempty TopologyByExample.Telophase := condition837
  have _h1662 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact843 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact845 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact846 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1665 : Nonempty TopologyByExample.Telophase := condition837
  have _h1666 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic57 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact847 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact848 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact847 fact508 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact849 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1671 : Nonempty TopologyByExample.Telophase := condition837
  have _h1672 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact834 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact850 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact851 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact852 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact851 fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact853 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact854 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact853 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact855 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact856 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic77 _ _ _ fact854 fact855 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact857 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1683 : Nonempty TopologyByExample.Telophase := condition837
  have _h1684 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact856 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact858 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1687 : Nonempty TopologyByExample.Telophase := condition837
  have _h1688 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact183 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact859 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact860 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1691 : Nonempty TopologyByExample.Telophase := condition837
  have _h1692 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact859 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact861 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact862 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic0 _ _ fact861 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact863 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact862 fact549 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact864 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic11 _ _ _ fact505 fact859 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact865 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1701 : Nonempty TopologyByExample.Telophase := condition837
  have _h1702 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic70 _ _ _ fact864 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact866 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact850 fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact867 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact868 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1709 : Nonempty TopologyByExample.Telophase := condition837
  have _h1710 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact867 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact869 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic11 _ _ _ fact842 fact836 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact870 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1715 : Nonempty TopologyByExample.Telophase := condition837
  have _h1716 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic76 _ _ _ _ _ fact869 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact871 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact861 fact686 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact872 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic26 _ _ _ fact226 fact183 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact873 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact874 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1725 : Nonempty TopologyByExample.Telophase := condition837
  have _h1726 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact873 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact875 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact842 fact512 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact876 : T0Space TopologyByExample.Telophase :=
  propLogic0 _ _ fact841 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact877 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact876 fact226 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact878 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1735 : Nonempty TopologyByExample.Telophase := condition837
  have _h1736 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact514 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact879 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact514 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact880 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1741 : Nonempty TopologyByExample.Telophase := condition837
  have _h1742 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact879 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact881 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1745 : Nonempty TopologyByExample.Telophase := condition837
  have _h1746 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic71 _ _ _ _ _ fact872 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact882 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact879 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact883 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic7 _ _ _ fact226 fact882 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact884 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1753 : Nonempty TopologyByExample.Telophase := condition837
  have _h1754 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact883 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact885 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact886 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h1757 : Nonempty TopologyByExample.Telophase := condition837
  have _h1758 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic67 _ _ _ _ _ _ _ fact885 fact707 fact709 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact887 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1761 : Nonempty TopologyByExample.Telophase := condition837
  have _h1762 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic57 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact888 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact889 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1765 : Nonempty TopologyByExample.Telophase := condition837
  have _h1766 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic13 _ _ _ fact888 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact890 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact841 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact891 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic28 _ _ _ fact890 fact729 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact892 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact893 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic11 _ _ _ fact705 fact892 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact894 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1775 : Nonempty TopologyByExample.Telophase := condition837
  have _h1776 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic70 _ _ _ fact893 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact895 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact896 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic28 _ _ _ fact895 fact708 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact897 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1781 : Nonempty TopologyByExample.Telophase := condition837
  have _h1782 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic13 _ _ _ fact743 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact898 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic28 _ _ _ fact876 fact728 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact899 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1787 : Nonempty TopologyByExample.Telophase := condition837
  have _h1788 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic13 _ _ _ fact747 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact900 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact901 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h1793 : Nonempty TopologyByExample.Telophase := condition837
  have _h1794 : Nonempty TopologyByExample.SpecRealSpace := condition695
  propLogic13 _ _ _ fact900 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact902 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact896 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
theorem fact903 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact904 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic3 _ _ fact903 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact905 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic3 _ _ fact904 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact906 : Countable ℚ := inferInstance
theorem fact907 : SigmaCompactSpace ℚ :=
  propLogic3 _ _ fact906 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact908 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact909 : T2Space ℚ :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact910 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact911 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact910 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact912 : ¬(BaireSpace ℚ) :=
  propLogic93 _ _ _ _ _ fact905 fact907 fact909 fact911 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition913 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h1811 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h1811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition914 : Nonempty ℚ := by
  have h1813 : Nonempty ℚ := inferInstance
  exact h1813
theorem fact915 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1812 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h1814 : Nonempty ℚ := condition914
  propLogic63 _ _ _ _ _ _ _ fact912 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact916 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact917 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1817 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h1818 : Nonempty ℚ := condition914
  propLogic74 _ _ _ _ _ fact916 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact918 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact919 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact920 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic28 _ _ _ fact918 fact919 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact921 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic17 _ _ _ fact920 fact906 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact922 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact923 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact922 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact924 : T1Space ℚ :=
  propLogic0 _ _ fact909 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact925 : TopologyByExample.DSpace ℚ :=
  propLogic0 _ _ fact924 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact926 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic17 _ _ _ fact923 fact925 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact927 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact928 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1835 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h1836 : Nonempty ℚ := condition914
  propLogic61 _ _ _ fact927 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact929 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact930 : TopologyByExample.SoberSpace ℚ :=
  propLogic0 _ _ fact909 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact931 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic17 _ _ _ fact929 fact930 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact932 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact922 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact933 : TopologyByExample.TDSpace ℚ :=
  propLogic0 _ _ fact924 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact934 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic17 _ _ _ fact932 fact933 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact935 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact922 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact936 : T0Space ℚ :=
  propLogic0 _ _ fact924 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact937 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic17 _ _ _ fact935 fact936 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact938 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic17 _ _ _ fact922 fact924 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact939 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact940 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1857 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h1858 : Nonempty ℚ := condition914
  propLogic12 _ _ _ fact939 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact941 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (ℚ))))
theorem fact942 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact939 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact943 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic7 _ _ _ fact935 fact942 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact944 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h1867 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h1868 : Nonempty ℚ := condition914
  propLogic12 _ _ _ fact943 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact945 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact946 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact945 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact947 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact948 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic14 _ _ fact947 («conditional_rule.closed-extension-alexandrov-reflection» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact949 : ¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact948 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact950 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact946 («conditional_rule.closed-extension-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact951 : ¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact950 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact952 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact953 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1886 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h1887 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h1886
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h1886
    let h_countable_bounded := h1887
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact954 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact952 fact953 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact955 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact956 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact955 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact957 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact958 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact957 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact959 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact960 : TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact956 fact959 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact961 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1901 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1901
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact962 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact961 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact963 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1904 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1904
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact964 : CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact962 fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact965 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact945 («conditional_rule.closed-extension-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact966 : ¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact965 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact967 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact955 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact968 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact967 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact969 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact968 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact970 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact957 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact971 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact972 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact969 fact971 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact973 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact974 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact973 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact975 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact976 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1928 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h1928
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h1928
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact977 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic20 _ _ _ _ fact975 fact957 fact976 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact978 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact974 fact977 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact979 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic78 _ _ _ _ fact973 fact955 fact946 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact980 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact979 («conditional_rule.closed-extension-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact981 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact980 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact982 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1941 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h1941
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact983 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact982 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact984 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact983 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact985 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact976 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact986 : FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact984 fact985 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact987 : LocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact967 («conditional_rule.closed-extension-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact988 : LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact987 fact970 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact989 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact990 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic13 _ _ _ fact989 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact991 : SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact982 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact992 : SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact991 fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact993 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic79 _ _ _ _ fact973 fact967 fact945 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact994 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact993 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact995 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact994 («conditional_rule.closed-extension-sober» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact996 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact997 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic34 _ _ _ fact955 fact947 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact998 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact997 («conditional_rule.closed-extension-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact999 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact998 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1000 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1001 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ fact1000 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1002 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact1001 fact975 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1003 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact993 («conditional_rule.closed-extension-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1004 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ fact1003 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1005 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact523 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1006 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact151 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1007 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact304 fact535 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1008 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact162 fact169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1009 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact183 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1010 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact307 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1011 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact308 fact549 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1012 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact312 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1013 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact161 fact168 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1014 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact203 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1015 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1016 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact316 fact1015 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1017 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact317 fact686 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1018 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact873 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1019 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic82 _ _ _ fact223 fact226 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1020 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact322 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1021 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact323 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1022 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic27 _ _ _ fact872 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1023 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic12 _ _ _ fact311 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1024 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact1025 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1024 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1026 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic22 _ _ _ fact922 fact1025 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1027 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2022 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2023 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact1026 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1028 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1027 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1029 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic11 _ _ _ fact932 fact1026 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1030 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1031 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2032 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2033 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact1030 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1032 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1031 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1033 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2038 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2039 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic21 _ _ _ fact1029 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1034 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1033 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1035 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2044 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2045 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic57 _ _ _ _ _ fact916 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1036 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1035 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1037 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ _ fact151 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1038 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1039 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact1038 fact535 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1040 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact304 fact1039 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1041 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1042 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1043 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact1042 fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1044 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact162 fact1043 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1045 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact920 fact178 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1046 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact175 fact1045 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1047 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2068 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2069 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact183 («conditional_rule.product-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1048 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1047 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1049 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ _ fact307 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1050 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact918 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1051 : FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact1050 fact549 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1052 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact308 fact1051 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1053 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact1041 fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1054 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact161 fact1053 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ _ fact203 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic11 _ _ _ fact932 fact1026 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2090 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2091 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic76 _ _ _ _ _ fact1056 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1058 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1057 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1059 : SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact918 fact686 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1060 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact317 fact1059 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1061 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2100 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2101 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic13 _ _ _ fact873 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1062 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1061 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1063 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact932 fact512 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1064 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact320 fact1063 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1065 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) :=
  propLogic28 _ _ _ fact935 fact226 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1066 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  propLogic18 _ _ _ fact223 fact1065 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1067 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) :=
  have _h2114 : Nonempty TopologyByExample.TwoLimitSequence := condition913
  have _h2115 : Nonempty TopologyByExample.NatUpperSpace := condition132
  propLogic71 _ _ _ _ _ fact872 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic13 _ _ _ fact1067 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
theorem fact1069 : ¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact331 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1070 : ¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact338 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1071 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact1072 : ¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic27 _ _ _ fact1071 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1073 : ¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact345 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1074 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1075 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic82 _ _ _ fact346 fact1074 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1076 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact347 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1077 : ¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1078 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1079 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic3 _ _ fact1078 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1080 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1081 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic82 _ _ _ fact349 fact1080 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1082 : ¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1083 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact1084 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic27 _ _ _ fact1083 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1085 : ¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1086 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact1087 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact1086 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1088 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic82 _ _ _ fact355 fact1087 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1089 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic82 _ _ _ fact348 fact1079 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1090 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact357 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1092 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic12 _ _ _ fact358 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1093 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic26 _ _ _ fact1093 fact1083 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact1095 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact1096 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic27 _ _ _ fact1095 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1097 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1098 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic27 _ _ _ fact1097 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1099 : T0Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) :=
  propLogic82 _ _ _ fact360 fact1093 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1100 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) :=
  propLogic27 _ _ _ fact1094 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
theorem fact1101 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic21 _ _ _ fact765 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1102 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact789 fact178 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1103 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic13 _ _ _ fact183 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1104 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic33 _ _ _ fact763 fact774 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1105 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact1104 fact1015 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1106 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic18 _ _ _ fact787 fact226 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1107 : ¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact614 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1108 : ¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact621 («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1109 : ¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact627 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1110 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2188 : Nonempty TopologyByExample.Telophase := condition837
  have _h2189 : Nonempty ℚ := condition914
  propLogic74 _ _ _ _ _ fact845 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1111 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1110 («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1112 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1113 : ¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2196 : Nonempty TopologyByExample.Telophase := condition837
  have _h2197 : Nonempty ℚ := condition914
  propLogic27 _ _ _ fact1112 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1114 : ¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1113 («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1115 : ¬(PrespectralSpace ℚ) :=
  propLogic1 _ _ fact911 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1116 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2204 : Nonempty TopologyByExample.Telophase := condition837
  have _h2205 : Nonempty ℚ := condition914
  propLogic27 _ _ _ fact1115 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1117 : ¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1116 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1118 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic10 _ _ _ fact930 fact911 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1119 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2212 : Nonempty TopologyByExample.Telophase := condition837
  have _h2213 : Nonempty ℚ := condition914
  propLogic27 _ _ _ fact1118 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1120 : ¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1119 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1121 : ¬(Countable ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2218 : Nonempty TopologyByExample.Telophase := condition837
  have _h2219 : Nonempty ℚ := condition914
  propLogic12 _ _ _ fact856 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1122 : ¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1121 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1123 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic17 _ _ _ fact890 fact925 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1124 : TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic18 _ _ _ fact1123 fact643 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1125 : ¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact647 («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1126 : FirstCountableTopology ℚ :=
  propLogic0 _ _ fact908 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1127 : FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic17 _ _ _ fact862 fact1126 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1128 : FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic18 _ _ _ fact1127 fact652 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1129 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2236 : Nonempty TopologyByExample.Telophase := condition837
  have _h2237 : Nonempty ℚ := condition914
  propLogic62 _ _ _ fact911 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1130 : ¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1129 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1131 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2244 : Nonempty TopologyByExample.Telophase := condition837
  have _h2245 : Nonempty ℚ := condition914
  propLogic27 _ _ _ fact1131 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ _ fact1132 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1134 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact658 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1135 : SecondCountableTopology ℚ :=
  propLogic33 _ _ _ fact906 fact1126 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1136 : SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic17 _ _ _ fact861 fact1135 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1137 : SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic18 _ _ _ fact1136 fact659 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1138 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact660 («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1139 : ¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact661 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1140 : T0Space ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic17 _ _ _ fact876 fact936 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1141 : T0Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic18 _ _ _ fact1140 fact663 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic13 _ _ _ fact668 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1143 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1144 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact300 fact1143 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1145 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1146 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact1145 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1147 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1148 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic33 _ _ _ fact1145 fact1147 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1149 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic3 _ _ fact1148 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1150 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2278 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2278
theorem fact1151 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2277 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h2279 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1150
  propLogic60 _ _ _ _ _ _ _ fact759 fact1146 fact1149 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1152 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic18 _ _ _ fact364 fact1151 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1153 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic82 _ _ _ fact1144 fact1152 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1154 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2286 : Nonempty TopologyByExample.PosetTwoZeros := condition760
  have _h2287 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1150
  propLogic74 _ _ _ _ _ fact765 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1155 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic13 _ _ _ fact1154 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1156 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic27 _ _ _ fact1155 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1157 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic21 _ _ _ fact373 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1158 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic27 _ _ _ fact1157 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1159 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact308 fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1160 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1161 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1160 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1162 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic17 _ _ _ fact777 fact1161 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1163 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic18 _ _ _ fact375 fact1162 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1164 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic82 _ _ _ fact1159 fact1163 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1165 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact1166 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact316 fact1165 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1167 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic17 _ _ _ fact763 fact1145 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1168 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic17 _ _ _ fact774 fact1147 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1169 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic33 _ _ _ fact1167 fact1168 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1170 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic18 _ _ _ fact377 fact1169 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1171 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic82 _ _ _ fact1166 fact1170 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1172 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact317 fact600 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1173 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic17 _ _ _ fact829 fact1160 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1174 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic18 _ _ _ fact378 fact1173 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1175 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic82 _ _ _ fact1172 fact1174 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1176 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic21 _ _ _ fact381 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1177 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic27 _ _ _ fact1176 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1178 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic82 _ _ _ fact223 fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1179 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1180 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic17 _ _ _ fact787 fact1179 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1181 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic18 _ _ _ fact379 fact1180 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1182 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic82 _ _ _ fact1178 fact1181 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1183 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic21 _ _ _ fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1184 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic27 _ _ _ fact1183 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1185 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic21 _ _ _ fact578 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1186 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic21 _ _ _ fact582 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1187 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact1143 fact364 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1188 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic21 _ _ _ fact581 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1189 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact585 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1190 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact1189 fact367 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1191 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact594 fact368 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1192 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact586 fact369 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1193 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact597 fact371 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1194 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact373 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1195 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact374 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1196 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact601 fact375 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1197 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact376 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1198 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact587 fact370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1199 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact1165 fact377 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1200 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact600 fact378 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1201 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact381 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1202 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic21 _ _ _ fact577 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1203 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic18 _ _ _ fact576 fact379 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1204 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact383 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1205 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact384 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1206 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1207 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic13 _ _ _ fact386 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1208 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1209 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1210 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic11 _ _ _ fact585 fact1209 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1211 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact577 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1212 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1213 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1212 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1214 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic7 _ _ _ fact576 fact1213 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
